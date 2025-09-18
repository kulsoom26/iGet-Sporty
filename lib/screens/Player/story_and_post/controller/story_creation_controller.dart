import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/screens/Player/community_home/controller/community_home_controller.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/services/story_services.dart';

class StoryCreationController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  XFile? selectedImage;
  var isLoading = false.obs;

  Future<void> captureImage() async {
    selectedImage = await _picker.pickImage(source: ImageSource.camera);
    if (selectedImage != null) {
      update();
    }
  }

  Future<void> selectImageFromGallery() async {
    selectedImage = await _picker.pickImage(source: ImageSource.gallery);
    if (selectedImage != null) {
      update();
    }
  }

  Future<void> addStory() async {
    if (selectedImage == null) {
      showCustomSnackbar(
        "Error",
        "Please add an image first",
      );
    } else {
      try {
        isLoading(true);
        // String image = '';

        // String imageUrl = await HttpServiceManager.uploadImage(File(selectedImage!.path));
        // if (imageUrl.isNotEmpty) {
        //   image = imageUrl;

        Map<String, dynamic> response = await StoryServices.addStory(
          {
            "image": "https://placehold.co/800@2x.png",
          },
        );

        if (response['success'] == true) {
          var story = response['story'];

          final CommunityHomeController homeController = Get.find();
          final PlayerHomeController controller = Get.find();
          final existingUserStories = homeController.stories
              .where((s) => s.userId == controller.userData.id)
              .toList();

          log('storiess $existingUserStories');
          Get.back();
          // Insert at the first index
          final newStory = StoryModel(
            id: story['_id'],
            userId: story['user'],
            userName: controller.userData.name!,
            userImg: controller.userData.profilePicture!,
            isNewStory: story['active'],
            imagePath: story['image'],
          );
          if (existingUserStories.isNotEmpty) {
            // Add to existing user's story group
            homeController.stories.add(newStory);
          } else {
            // Add new story for the user
            homeController.stories.insert(0, newStory);
          }
          showCustomSnackbar(
            "Success",
            response['message'],
            backgroundColor: Colors.green,
          );
        } else {
          _handleError(response['message'] ?? 'Something went wrong');
        }
        // } else {
        //   _handleError("Failed to upload image");
        //   throw Exception("Failed to upload image");
        // }
      } catch (e, stackTrace) {
        log("${e.toString()}  $stackTrace");
        _handleError('Failed to add post. Please try again.');
      } finally {
        isLoading(false);
      }
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
