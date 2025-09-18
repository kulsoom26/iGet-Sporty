import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/post_model.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/screens/Player/community_home/controller/community_home_controller.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/services/post_services.dart';

class PostController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  RxList<XFile> selectedImages = <XFile>[].obs;
  RxString description = ''.obs;
  RxList<String> tags = <String>[].obs;
  var isLoading = false.obs;

  remove() {
    super.onInit();
    description.value = '';
    selectedImages.value = <XFile>[].obs;
  }

  Future<void> pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images != null) {
      selectedImages.assignAll(images);
    }
  }

  void updateDescription(String text) {
    description.value = text;
  }

  void updateTags(List<String> newTags) {
    tags.assignAll(newTags);
  }

  Future<void> addPost() async {
    if (description.isEmpty) {
      showCustomSnackbar(
        "Error",
        "Please add a description",
      );
    } else if (selectedImages.isEmpty) {
      showCustomSnackbar(
        "Error",
        "Please add at least one image",
      );
    } else {
      try {
        final PlayerHomeController homeController = Get.find();
        isLoading(true);
        List<String> imageUrls = [];
        // for (var image in selectedImages) {
        //   String imageUrl =
        //       await HttpServiceManager.uploadImage(File(image));
        //   if (imageUrl.isNotEmpty) {
        //     imageUrls.add(imageUrl);
        //   } else {
        //     _handleError("Failed to upload image");
        //     throw Exception("Failed to upload image");
        //   }
        // }
        Map<String, dynamic> response = await PostServices.addPost(
          {
            "title": "no",
            "tags": tags,
            "description": description.value,
            "likes": [],
            "user": homeController.userData.id,
            "comment": [],
            "image": [
              "https://placehold.co/800@2x.png",
              "https://placehold.co/800@2x.png"
            ]
          },
        );

        if (response['success'] == true) {
          var post = response['post']['post'];

          var user = UserModel.fromJson(response['post']['user']);

          final CommunityHomeController homeController = Get.find();
          Get.back();
          homeController.posts.insert(
            0,
            PostModel(
              id: post['_id'] ?? '', // Ensure a fallback value
              user: user,
              postDescription:
                  post['description'], // Ensure `user` is not null and valid
              postImages:
                  post['image'] ?? [], // Use an empty list if `image` is null
              createdAt: DateTime.parse(post['createdAt']),
              updatedAt: DateTime.parse(post['updatedAt']),
              likes: post['likes'] ?? [], // Ensure it's a list
              postComments: post['comment'] ?? [], // Ensure it's a list
            ),
          );
          showCustomSnackbar(
            "Success",
            response['message'],
            backgroundColor: Colors.green,
          );
        } else {
          _handleError(response['message'] ?? 'Something went wrong');
        }
        // } else {
        //   _handleError('Failed to upload image');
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
