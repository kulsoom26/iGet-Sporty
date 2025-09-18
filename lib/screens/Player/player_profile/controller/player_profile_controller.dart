import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/services/profile_services.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/utils/app_strings.dart';

class PlayerProfileController extends GetxController {
  var player = UserModel(phoneNumber: '', password: '', role: '').obs;

  var selectedGender = ''.obs;
  var selectedCity = ''.obs;
  var selectedSports = <String>[].obs;
  var frontCnicImage = ''.obs;
  var backCnicImage = ''.obs;
  var dateOfBirthController = ''.obs;
  var profileImage = ''.obs;
  var nameController = TextEditingController();
  final picker = ImagePicker();
  var isUpdateMode = false.obs;
  var isLoading = false.obs;
  var isLoadingProfile = false.obs;
  final PreferencesService prefs = PreferencesService();

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments == true) {
      isUpdateMode.value = true;
      viewProfile();
    }
  }

  Future<void> viewProfile() async {
    try {
      isLoadingProfile(true);

      Map<String, dynamic> response = await ProfileServices.viewPlayerProfile();

      if (response['success'] == true) {
        var data = response['data']['user'];
        if (data != null) {
          player.value = UserModel.fromJson(data);
          _loadDummyData(player.value);
        }
      } else {
        _handleError(response['message'] ?? 'Something went wrong');
      }
    } catch (e, stackTrace) {
      log('Error: $e\n$stackTrace');
      _handleError('Failed to load profile.');
    } finally {
      isLoadingProfile(false);
    }
  }

  void _loadDummyData(UserModel player) {
    profileImage.value = player.profilePicture ?? '';
    nameController.text = player.name ?? '';
    selectedGender.value = player.gender ?? '';
    dateOfBirthController.value = player.dateOfBirth != null
        ? formatDateOfBirth(player.dateOfBirth!)
        : '';
    selectedCity.value = player.city ?? '';
    selectedSports.value = player.interestedSports!;
    frontCnicImage.value = player.cnicFrontImage ?? '';
    backCnicImage.value = player.cnicBackImage ?? '';
  }

  Future<void> pickImage(bool isCamera, bool isFront) async {
    final pickedFile = await picker.pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (pickedFile != null) {
      if (isFront) {
        frontCnicImage.value = pickedFile.path;
      } else {
        backCnicImage.value = pickedFile.path;
      }
    }
  }

  Future<void> pickProfileImage(
    bool isCamera,
  ) async {
    final pickedFile = await picker.pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (pickedFile != null) {
      profileImage.value = pickedFile.path;
    }
  }

  void removeCnicImage(bool isFront) {
    if (isFront) {
      frontCnicImage.value = '';
    } else {
      backCnicImage.value = '';
    }
  }

  void toggleSportSelection(String sport) {
    if (selectedSports.contains(sport)) {
      selectedSports.remove(sport);
    } else {
      selectedSports.add(sport);
    }
  }

  String formatDateOfBirth(DateTime date) {
    final DateFormat formatter = DateFormat('d MMMM, y');
    return formatter.format(date);
  }

  Future<void> updateProfile() async {
    if (!isUpdateMode.value &&
        (nameController.text.isEmpty ||
            selectedGender.value.isEmpty ||
            selectedCity.value.isEmpty ||
            dateOfBirthController.value.isEmpty ||
            profileImage.value.isEmpty ||
            frontCnicImage.value.isEmpty ||
            backCnicImage.value.isEmpty ||
            selectedSports.isEmpty)) {
      showCustomSnackbar(
        "Error",
        "Please fill all fields and upload images",
      );
    } else {
      try {
        isLoading(true);
        //  String url = await HttpServiceManager.uploadUserProfileImage(
        //     File(profileImage.value));
        //      String cnicFrontUrl = await HttpServiceManager.uploadUserProfileImage(
        //     File(frontCnicImage.value));
        //      String cnicBackUrl = await HttpServiceManager.uploadUserProfileImage(
        //     File(backCnicImage.value));
        // if (url != '') {
        Map<String, dynamic> response =
            await ProfileServices.updatePlayerProfile(
          {
            'profilePicture': "https://placehold.co/600x400/png",
            'name': nameController.text.trim(),
            'gender': selectedGender.value,
            'dateOfBirth': dateOfBirthController.value,
            'city': selectedCity.value,
            'interestedSports': selectedSports,
            'cnicFrontImage': "",
            'cnicBackImage': "",
          },
        );
        log('res $response');
        if (response['success'] == true &&
            response['data']['success'] == true) {
          var user = response['data']['data'];
          final userResponseModel =
              UserModel.fromJson(response['data']['data']);

          if (isUpdateMode.value) {
            prefs.saveUserModel(userResponseModel);

            Get.back();

            showCustomSnackbar(
              "Success",
              response['message'],
              backgroundColor: Colors.green,
            );
          } else {
            prefs.setUserLogin(true);
            prefs.setUserType(user['role']);
            prefs.saveUserModel(userResponseModel);

            Get.offAllNamed(kEnableLocationScreenRoute);

            showCustomSnackbar(
              "Success",
              response['message'],
              backgroundColor: Colors.green,
            );
          }
        } else {
          _handleError(
              response['message']['message'] ?? 'Something went wrong');
        }
        // } else {
        //   _handleError('Failed to upload image');
        // }
      } catch (e) {
        print(e.toString());
        _handleError('Failed to update profile. Please try again.');
      } finally {
        isLoading(false);
      }
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
