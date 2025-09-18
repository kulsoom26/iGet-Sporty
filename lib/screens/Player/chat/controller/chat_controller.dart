import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/message_model.dart';

class ChatController extends GetxController {
  final messageController = TextEditingController();
  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxList<File> selectedImages = <File>[].obs;
  final picker = ImagePicker();
  final FlutterSoundPlayer _audioPlayer = FlutterSoundPlayer();
  FlutterSoundRecorder? _recorder;
  RxBool isRecording = false.obs;
  RxBool isPaused = false.obs;
  RxBool isPlayingAudio = false.obs;
  RxString recordingDuration = "00:00".obs;
  RxDouble audioSliderValue = 0.0.obs;
  RxString audioPosition = "00:00".obs;
  String? audioPath;
  Timer? _timer;
  int _recordingTimeInSeconds = 0;

  @override
  void onInit() {
    super.onInit();

    _recorder = FlutterSoundRecorder();
    _audioPlayer.openPlayer();
    _initRecorder();
  }

  @override
  void onClose() {
    _recorder?.closeRecorder();
    _audioPlayer.closePlayer();
    super.onClose();
  }

  Future<void> _initRecorder() async {
    var status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      showCustomSnackbar("Permission Denied",
          "Microphone access is required to record audio.");
      return;
    }

    if (await Permission.storage.request().isGranted) {
      await _recorder?.openRecorder();
    } else {
      showCustomSnackbar("Permission Denied", "Storage access is required.");
    }
  }

  Future<void> pickImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      selectedImages.add(File(pickedFile.path));
    }
  }

  Future<void> pickImagesFromGallery() async {
    final pickedFiles = await picker.pickMultiImage();
    selectedImages.addAll(pickedFiles.map((e) => File(e.path)));
  }

  void startRecording() async {
    if (_recorder?.isRecording ?? false) return;
    Directory appDirectory = await getApplicationDocumentsDirectory();
    String filePath = '${appDirectory.path}/recorded_audio.aac';
    audioPath = filePath;

    await _recorder?.startRecorder(toFile: filePath);
    isRecording.value = true;
    isPaused.value = false;
    _startTimer();
  }

  void stopRecording() async {
    await _recorder?.stopRecorder();
    isRecording.value = false;
    _stopTimer();
    sendAudioMessage();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _recordingTimeInSeconds++;
      recordingDuration.value = _formatDuration(_recordingTimeInSeconds);
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _recordingTimeInSeconds = 0;
    recordingDuration.value = "00:00";
  }

  String _formatDuration(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  void sendAudioMessage() {
    if (audioPath != null) {
      messages.add(MessageModel(
        sender: 'user',
        message: '',
        audio: File(audioPath!),
        timestamp: DateTime.now(),
      ));
      audioPath = null;
    }
  }

  void sendMessage() {
    if (selectedImages.isNotEmpty || messageController.text.isNotEmpty) {
      messages.add(MessageModel(
          sender: 'user',
          message: messageController.text,
          images: selectedImages.toList(),
          timestamp: DateTime.now()));
      messageController.clear();
      selectedImages.clear();
    }
  }

  void toggleAudioPlayback(File audioFile) async {
    if (isPlayingAudio.value) {
      await _audioPlayer.stopPlayer();
      isPlayingAudio.value = false;
      _stopAudioTimer();
    } else {
      await _audioPlayer.startPlayer(
        fromURI: audioFile.path,
        whenFinished: () {
          isPlayingAudio.value = false;
          audioSliderValue.value = 0.0;
          _stopAudioTimer();
        },
      );

      isPlayingAudio.value = true;

      audioSliderValue.value = 0.0;
      _startAudioTimer();
    }
  }

  void _stopAudioTimer() {
    _timer?.cancel();
  }

  void _startAudioTimer() {
    audioPosition.value = "00:00";
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      audioSliderValue.value += 1;
      audioPosition.value = _formatDuration(audioSliderValue.value.toInt());
    });
  }

  void seekTo(double position) async {
    await _audioPlayer.seekToPlayer(Duration(seconds: position.toInt()));
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
  }
}
