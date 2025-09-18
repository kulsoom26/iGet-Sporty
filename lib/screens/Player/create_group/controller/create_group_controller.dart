import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/screens/Player/groups/controller/all_groups_controller.dart';
import 'package:sporty_app/services/group_services.dart';

class CreateGroupController extends GetxController {
  Rx<File?> groupImage = Rx<File?>(null);
  TextEditingController groupNameController = TextEditingController();
  TextEditingController privacyController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  var isLoading = false.obs;

  void pickProfileImage(bool isCamera) async {
    final pickedFile = await _picker.pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (pickedFile != null) {
      groupImage.value = File(pickedFile.path);
    }
  }

  void setPrivacy(String privacy) {
    privacyController.text = privacy;
  }

  Future<void> createGroup() async {
    if (groupNameController.text.isEmpty) {
      showCustomSnackbar('Error', 'Please enter a name');
      return;
    } else if (groupImage.value == null) {
      showCustomSnackbar('Error', 'Please pick an image');
      return;
    } else {
      try {
        isLoading(true);

        Map<String, dynamic> response = await GroupServices.createGroup(
          {
            "name": groupNameController.text.trim(),
            "image": "https://placehold.co/800@2x.png",
          },
        );

        if (response['success'] == true &&
            response['group']['success'] == true) {
          final AllGroupsController controller = Get.find();

          Get.back();
          controller.fetchGroups();
          showCustomSnackbar(
            "Success",
            response['group']['message'],
            backgroundColor: Colors.green,
          );
        } else {
          _handleError(response['group']['message'] ?? 'Something went wrong');
        }
      } catch (e, stackTrace) {
        log("${e.toString()}  $stackTrace");
        _handleError('Failed to create group. Please try again.');
      } finally {
        isLoading(false);
      }
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
