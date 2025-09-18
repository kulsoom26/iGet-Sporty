import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_radiobutton.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/image_picker_dialog.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/screens/Player/player_profile/controller/player_profile_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class PlayerProfileScreen extends StatelessWidget {
  final PlayerProfileController controller = Get.find();

  PlayerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'User Profile'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: Obx(() =>
            controller.isLoadingProfile.value && controller.isUpdateMode.value
                ? const Center(
                    child: CircularProgressIndicator(
                      color: kPrimaryColor,
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: getHeight(21)),
                        _buildProfileImage(),
                        SizedBox(height: getHeight(21)),
                        Text("Name",
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontWeight: FontWeight.w600)),
                        SizedBox(height: getHeight(12)),
                        _buildNameField(),
                        SizedBox(height: getHeight(12)),
                        Text("Gender",
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontWeight: FontWeight.w600)),
                        _buildGenderSelection(),
                        SizedBox(height: getHeight(6)),
                        Text("Date of Birth",
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontWeight: FontWeight.w600)),
                        SizedBox(height: getHeight(12)),
                        _buildDateOfBirthField(context),
                        if (!controller.isUpdateMode.value) ...[
                          SizedBox(height: getHeight(12)),
                          Text("City",
                              style: AppStyles.blackTextStyle()
                                  .copyWith(fontWeight: FontWeight.w600)),
                          SizedBox(height: getHeight(12)),
                          _buildCityDropdown(context),
                        ],
                        SizedBox(height: getHeight(12)),
                        Text("Interested Sports",
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontWeight: FontWeight.w600)),
                        SizedBox(height: getHeight(12)),
                        _buildInterestedSportsField(context),
                        SizedBox(height: getHeight(12)),
                        _buildSelectedSports(),
                        if (!controller.isUpdateMode.value) ...[
                          Text("Upload CNIC",
                              style: AppStyles.blackTextStyle()
                                  .copyWith(fontWeight: FontWeight.w600)),
                          SizedBox(height: getHeight(12)),
                          _buildCnicUploadSection(),
                          SizedBox(height: getHeight(12)),
                          _buildCnicImagesDisplay(),
                        ],
                        SizedBox(height: getHeight(30)),
                        _buildContinueButton(),
                        SizedBox(height: getHeight(20)),
                      ],
                    ),
                  )),
      ),
    );
  }

  Widget _buildProfileImage() {
    return Center(
      child: Stack(
        children: [
          Obx(() => CircleAvatar(
                radius: getWidth(50),
                backgroundImage: controller.profileImage.value.isNotEmpty
                    ? controller.profileImage.value.startsWith('/')
                        ? FileImage(File(controller.profileImage.value))
                        : controller.profileImage.value.startsWith('http')
                            ? NetworkImage(controller.profileImage.value)
                            : AssetImage(kProfileAvatar) as ImageProvider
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
    );
  }

  Widget _buildNameField() {
    return CustomTextField(
      height: 47,
      controller: controller.nameController,
      hintText: "Enter Name",
    );
  }

  Widget _buildGenderSelection() {
    return Obx(() => Row(
          children: [
            Radio(
              value: 'Male',
              groupValue: controller.selectedGender.value,
              onChanged: (value) {
                controller.selectedGender.value = value as String;
              },
            ),
            const Text("Male"),
            Radio(
              value: 'Female',
              groupValue: controller.selectedGender.value,
              onChanged: (value) {
                controller.selectedGender.value = value as String;
              },
            ),
            const Text("Female"),
          ],
        ));
  }

  Widget _buildDateOfBirthField(BuildContext context) {
    return Obx(() => CustomTextField(
          controller: TextEditingController(
              text: controller.dateOfBirthController.value),
          hintText: "Date of Birth",
          readOnly: true,
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (pickedDate != null) {
              String formattedDate = controller.formatDateOfBirth(pickedDate);
              controller.dateOfBirthController.value = formattedDate;
            }
          },
        ));
  }

  Widget _buildCityDropdown(BuildContext context) {
    return Obx(() => CustomTextField(
          controller:
              TextEditingController(text: controller.selectedCity.value),
          hintText: "City",
          readOnly: true,
          onTap: () => _showCityDropdown(context),
        ));
  }

  Widget _buildInterestedSportsField(BuildContext context) {
    return CustomTextField(
      controller: TextEditingController(),
      hintText: "Interested Sports",
      readOnly: true,
      onTap: () => _showSportsBottomSheet(context),
    );
  }

  Widget _buildSelectedSports() {
    return Obx(() => controller.selectedSports.isEmpty
        ? const SizedBox.shrink()
        : SizedBox(
            height: getHeight(58),
            child: ListView.builder(
              padding:
                  EdgeInsets.only(top: getHeight(8), bottom: getHeight(12)),
              scrollDirection: Axis.horizontal,
              itemCount: controller.selectedSports.length,
              itemBuilder: (context, index) {
                String sport = controller.selectedSports[index];
                return Padding(
                  padding: EdgeInsets.only(right: getWidth(12)),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: getHeight(9),
                          horizontal: getWidth(9),
                        ),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: kWhiteColor,
                            border: Border.all(color: kGreyColor)),
                        child: Center(
                          child: Text(
                            sport,
                            style: AppStyles.greyTextStyle(),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -getHeight(8),
                        right: -getWidth(10),
                        child: InkWell(
                          onTap: () {
                            controller.selectedSports.remove(sport);
                          },
                          child: Container(
                            height: getHeight(16),
                            width: getWidth(16),
                            decoration: const BoxDecoration(
                              color: kPrimaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.close,
                                size: 16.sp,
                                color: kWhiteColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ));
  }

  Widget _buildCnicUploadSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _showImagePickerDialog(true),
          child: Row(
            children: [
              Image.asset(kUploadIcon,
                  height: getHeight(50), width: getWidth(50)),
              SizedBox(width: getWidth(16)),
              Text(
                'Upload Front',
                style: AppStyles.greyTextStyle(),
              ),
            ],
          ),
        ),
        SizedBox(width: getWidth(14)),
        GestureDetector(
          onTap: () => _showImagePickerDialog(false),
          child: Row(
            children: [
              Image.asset(kUploadIcon,
                  height: getHeight(50), width: getWidth(50)),
              SizedBox(width: getWidth(16)),
              Text('Upload Back', style: AppStyles.greyTextStyle()),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCnicImagesDisplay() {
    return Obx(() => Row(
          children: [
            if (controller.frontCnicImage.value.isNotEmpty)
              _buildCnicImage(
                controller.frontCnicImage.value,
                () => controller.removeCnicImage(true),
              ),
            SizedBox(width: getWidth(10)),
            if (controller.backCnicImage.value.isNotEmpty)
              _buildCnicImage(
                controller.backCnicImage.value,
                () => controller.removeCnicImage(false),
              ),
          ],
        ));
  }

  Widget _buildCnicImage(String imagePath, VoidCallback onRemove) {
    return Stack(
      children: [
        imagePath.startsWith('http')
            ? Image.network(
                imagePath,
                height: getHeight(112),
                width: getWidth(154),
                fit: BoxFit.cover,
              )
            : Image.file(
                File(imagePath),
                height: getHeight(112),
                width: getWidth(154),
                fit: BoxFit.cover,
              ),
        Positioned(
          right: getWidth(2),
          top: getHeight(2),
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
                height: getHeight(16),
                width: getWidth(16),
                decoration: const BoxDecoration(
                  color: kPrimaryColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                    child: Icon(Icons.close, color: kWhiteColor, size: 16.sp))),
          ),
        ),
      ],
    );
  }

  Widget _buildContinueButton() {
    return Obx(() => controller.isLoading.value
        ? const Center(
            child: CircularProgressIndicator(
              color: kPrimaryColor,
            ),
          )
        : CustomButton(
            title: !controller.isUpdateMode.value ? "Continue" : 'Update',
            onTap: () {
              controller.updateProfile();
            },
          ));
  }

  void _showImagePickerDialog(bool isFront) {
    showDialog(
      context: Get.context!,
      builder: (context) => ImagePickerDialog(
        onCameraTap: () {
          controller.pickImage(true, isFront);
          Navigator.pop(context);
        },
        onGalleryTap: () {
          controller.pickImage(false, isFront);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showCityDropdown(BuildContext context) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: getWidth(315),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(15), vertical: getHeight(10)),
          decoration: const BoxDecoration(
            color: kWhiteColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Lahore',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.selectedCity.value = 'Lahore';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Karachi',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.selectedCity.value = 'Karachi';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Islamabad',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.selectedCity.value = 'Islamabad';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Multan',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.selectedCity.value = 'Multan';
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSportsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        height: getHeight(439),
        decoration: const BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.horizontal(
                left: Radius.circular(13), right: Radius.circular(14))),
        child: Column(
          children: [
            SizedBox(height: getHeight(16)),
            Text('Sports',
                style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: kBlackColor)),
            SizedBox(height: getHeight(34)),
            Expanded(
              child: ListView.builder(
                itemCount: sportsList.length,
                itemBuilder: (context, index) {
                  return Obx(() => Column(
                        children: [
                          CustomRadioButton(
                            label: sportsList[index].name,
                            isSelected: controller.selectedSports
                                .contains(sportsList[index].name),
                            onTap: () {
                              controller
                                  .toggleSportSelection(sportsList[index].name);
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: getWidth(20),
                                vertical: getHeight(22)),
                            child: Divider(
                              color: kBlackShadeColor.withOpacity(0.2),
                              height: 0,
                            ),
                          ),
                        ],
                      ));
                },
              ),
            ),
            SizedBox(height: getHeight(30)),
            CustomButton(
              height: 58,
              width: 353,
              borderRadius: 16,
              textSize: 18,
              onTap: () {
                Navigator.pop(context);
              },
              title: 'Close',
            ),
            SizedBox(height: getHeight(16)),
          ],
        ),
      ),
    );
  }
}
