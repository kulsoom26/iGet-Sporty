import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/Player/story_and_post/controller/story_creation_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class StoryCreationScreen extends StatelessWidget {
  final StoryCreationController controller = Get.find();

  StoryCreationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Add Story'),
      body: GetBuilder<StoryCreationController>(
        builder: (controller) {
          if (controller.selectedImage == null) {
            return Center(
              child: Text(
                'No story selected. Add a story to share!',
                style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
              ),
            );
          } else {
            return Column(
              children: [
                Expanded(
                  child: Image.file(
                    File(controller.selectedImage!.path),
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                SizedBox(height: getHeight(20)),
                Obx(() => controller.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: kPrimaryColor,
                        ),
                      )
                    : CustomButton(
                        width: 200,
                        height: 45,
                        title: 'Post Story',
                        onTap: () {
                          controller.addStory();
                        },
                      )),
                SizedBox(height: getHeight(20)),
              ],
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        onPressed: () {
          _showImageSourceSheet(context);
        },
        child: const Icon(Icons.add_a_photo, color: Colors.white),
      ),
    );
  }

  void _showImageSourceSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: kWhiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: getHeight(20)),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: kPrimaryColor),
                title: Text(
                  'Take a Photo',
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                ),
                onTap: () {
                  Navigator.pop(context); // Close the sheet
                  controller.captureImage();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo, color: kPrimaryColor),
                title: Text(
                  'Choose from Gallery',
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                ),
                onTap: () {
                  Navigator.pop(context); // Close the sheet
                  controller.selectImageFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
