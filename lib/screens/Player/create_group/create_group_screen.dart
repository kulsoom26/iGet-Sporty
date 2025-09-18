import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/image_picker_dialog.dart';
import 'package:sporty_app/screens/Player/create_group/controller/create_group_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class CreateGroupScreen extends StatelessWidget {
  final CreateGroupController controller = Get.find();

  CreateGroupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: customAppBar(title: ''),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: getWidth(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(30)),
            Center(
              child: Stack(
                children: [
                  Obx(() => CircleAvatar(
                        radius: 50,
                        backgroundImage: controller.groupImage.value != null
                            ? FileImage(controller.groupImage.value!)
                            : AssetImage(kProfileAvatar) as ImageProvider,
                      )),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        showDialog(
                          context: Get.context!,
                          builder: (context) => ImagePickerDialog(
                            onCameraTap: () {
                              controller.pickProfileImage(true);
                              Navigator.pop(context);
                            },
                            onGalleryTap: () {
                              controller.pickProfileImage(false);
                              Navigator.pop(context);
                            },
                          ),
                        );
                      },
                      child: Container(
                        height: getHeight(31),
                        width: getWidth(31),
                        decoration: const BoxDecoration(
                          color: kOrangeColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Image.asset(
                            kEditIcon,
                            height: getHeight(18),
                            width: getWidth(18),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(44)),
            Text("Group Name",
                style: AppStyles.blackTextStyle()
                    .copyWith(fontWeight: FontWeight.w600)),
            SizedBox(height: getHeight(12)),
            _buildTextField('Group Name', controller.groupNameController),
            SizedBox(height: getHeight(15)),
            Text("Choose Privacy",
                style: AppStyles.blackTextStyle()
                    .copyWith(fontWeight: FontWeight.w600)),
            SizedBox(height: getHeight(12)),
            _buildPrivacySelector(),
            SizedBox(height: getHeight(110)),
            Obx(() => controller.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(
                      color: kPrimaryColor,
                    ),
                  )
                : CustomButton(
                    title: 'Create',
                    height: 56,
                    width: double.infinity,
                    onTap: () {
                      controller.createGroup();
                    },
                  )),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return CustomTextField(
      controller: controller,
      hintText: label,
      textInputType: TextInputType.text,
    );
  }

  Widget _buildPrivacySelector() {
    return GestureDetector(
      onTap: () {
        _showPrivacyDialog();
      },
      child: AbsorbPointer(
        child: CustomTextField(
          controller: controller.privacyController,
          hintText: 'Choose Privacy',
          textInputType: TextInputType.text,
          suffix: const Icon(
            Icons.keyboard_arrow_down,
            color: kGreyColor,
          ),
        ),
      ),
    );
  }

  void _showPrivacyDialog() {
    showDialog(
      context: Get.context!,
      builder: (context) => Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: getWidth(315),
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(15), vertical: getHeight(10)),
            decoration: const BoxDecoration(
              color: kWhiteColor,
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Public',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setPrivacy('Public');
                  Get.back();
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Private',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setPrivacy('Private');
                  Get.back();
                },
              ),
            ]),
          )),
    );
  }
}
