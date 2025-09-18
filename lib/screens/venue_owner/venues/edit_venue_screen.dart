import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_radiobutton.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/screens/venue_owner/venues/controller/edit_venue_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class EditVenueScreen extends StatelessWidget {
  final EditVenueController controller = Get.find();

  EditVenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Edit Venue'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(46)),
              Text("Venue Name",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              SizedBox(height: getHeight(12)),
              _buildNameField(),
              SizedBox(height: getHeight(12)),
              Text("Location",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              SizedBox(height: getHeight(12)),
              _buildLocationField(),
              SizedBox(height: getHeight(12)),
              Text("Sports",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              SizedBox(height: getHeight(12)),
              _buildInterestedSportsField(context),
              SizedBox(height: getHeight(12)),
              _buildSelectedSports(),
              Text("Facilities",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              SizedBox(height: getHeight(12)),
              _buildFacilitiesField(context),
              SizedBox(height: getHeight(12)),
              _buildSelectedFacilities(),
              Text("Upload images",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              SizedBox(height: getHeight(12)),
              _buildUploadVenueImages(),
              SizedBox(height: getHeight(12)),
              _buildVenueImagesDisplay(),
              SizedBox(height: getHeight(16)),
              Text("Pricing(per hour)",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              SizedBox(height: getHeight(12)),
              _buildPricePerHourField(),
              SizedBox(height: getHeight(30)),
              _buildContinueButton(),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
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

  Widget _buildPricePerHourField() {
    return CustomTextField(
      height: 47,
      controller: controller.priceController,
      hintText: "Enter price",
      textInputType: TextInputType.number,
    );
  }

  Widget _buildLocationField() {
    return Obx(() => CustomTextField(
          height: 55,
          controller: TextEditingController(
              text: controller.selectedLocation.value.isEmpty
                  ? null
                  : controller.selectedLocation.value),
          hintText: "Enter location",
          onTap: () async {
            final selectedLocation = await Get.toNamed(kMapScreenRoute);
            if (selectedLocation != null && selectedLocation is String) {
              controller.selectedLocation.value = selectedLocation;
            }
          },
        ));
  }

  Widget _buildInterestedSportsField(BuildContext context) {
    return CustomTextField(
      controller: TextEditingController(),
      hintText: "Sports",
      readOnly: true,
      onTap: () => _showSportsBottomSheet(context),
    );
  }

  Widget _buildFacilitiesField(BuildContext context) {
    return CustomTextField(
      controller: controller.facilityController,
      hintText: "Enter facilities",
      suffixText: InkWell(
        onTap: () {
          controller.addFacility();
        },
        child: Text(
          'Add',
          style: AppStyles.primaryTextStyle(),
        ),
      ),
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

  Widget _buildSelectedFacilities() {
    return Obx(() => controller.facilities.isEmpty
        ? const SizedBox.shrink()
        : SizedBox(
            height: getHeight(58),
            child: ListView.builder(
              padding:
                  EdgeInsets.only(top: getHeight(8), bottom: getHeight(12)),
              scrollDirection: Axis.horizontal,
              itemCount: controller.facilities.length,
              itemBuilder: (context, index) {
                String facility = controller.facilities[index];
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
                            facility,
                            style: AppStyles.greyTextStyle(),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -getHeight(7),
                        right: -getWidth(9),
                        child: InkWell(
                          onTap: () {
                            controller.removeFacility(index);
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

  Widget _buildUploadVenueImages() {
    return GestureDetector(
      onTap: () => controller.pickImages(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(kUploadIcon, height: getHeight(50), width: getWidth(50)),
          SizedBox(width: getWidth(16)),
          Text(
            'Upload photos(s)',
            style: AppStyles.greyTextStyle(),
          ),
        ],
      ),
    );
  }

  Widget _buildVenueImagesDisplay() {
    return Obx(() => controller.venueImages.isEmpty
        ? const SizedBox.shrink()
        : SizedBox(
            height: getHeight(112),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: controller.venueImages.length,
              itemBuilder: (context, index) {
                final imagePath = controller.venueImages[index];
                return Padding(
                  padding: EdgeInsets.only(right: getWidth(8)),
                  child: _buildImages(imagePath, () {
                    controller.removeVenueImage(index);
                  }),
                );
              },
            ),
          ));
  }

  Widget _buildImages(String imagePath, VoidCallback onRemove) {
    return Stack(
      children: [
        imagePath.startsWith('/')
            ? Image.file(
                File(imagePath),
                height: getHeight(112),
                width: getWidth(154),
                fit: BoxFit.cover,
              )
            : Image.network(
                imagePath,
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
                                  .toggleSportSelection(sportsList[index]);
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

  Widget _buildContinueButton() {
    return Obx(() => controller.isLoading.value
        ? const Center(
            child: CircularProgressIndicator(
              color: kPrimaryColor,
            ),
          )
        : Center(
            child: CustomButton(
              title: "Continue",
              onTap: () {
                controller.updateVenue();
              },
            ),
          ));
  }
}
