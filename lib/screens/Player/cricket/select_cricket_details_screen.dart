import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/screens/Player/cricket/controller/cricket_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class SelectCricketDetailsScreen extends StatelessWidget {
  final CricketController controller = Get.find();

  SelectCricketDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: customAppBar(title: 'Match Details'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(36)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _teamSelection('Select Team A', 'A', context),
                  Image.asset(kVSIcon,
                      height: getHeight(50), width: getWidth(50)),
                  _teamSelection('Select Team B', 'B', context),
                ],
              ),
            ),
            SizedBox(height: getHeight(24)),
            SizedBox(height: getHeight(32)),
            Text('Match Format', style: AppStyles.blackTextStyle()),
            SizedBox(height: getHeight(12)),
            GestureDetector(
              onTap: () => _showMatchFormatDialog(context),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                    horizontal: getWidth(22), vertical: getHeight(17)),
                decoration: BoxDecoration(
                  border:
                      const Border(bottom: BorderSide(color: kGreyShade1Color)),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      kVenueIcon,
                      height: getHeight(24),
                      width: getWidth(24),
                      color: kGreyColor,
                    ),
                    SizedBox(width: getWidth(15)),
                    Obx(() => Text(
                          controller.matchFormat.value.isEmpty
                              ? 'Random / Tournament'
                              : controller.matchFormat.value,
                          style: AppStyles.blackTextStyle(),
                        )),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16.sp,
                      color: kGreyColor,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: getHeight(20)),
            Text('Who Won the Toss', style: AppStyles.blackTextStyle()),
            SizedBox(height: getHeight(10)),
            Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Radio(
                      value: controller.teamAName.isEmpty
                          ? 'Team A'
                          : controller.teamAName.value,
                      groupValue: controller.tossWonBy.value,
                      onChanged: (value) {
                        controller.setToss(value.toString(), '');
                      },
                    ),
                    Text('Team A', style: AppStyles.greyTextStyle()),
                    Radio(
                      value: controller.teamBName.isEmpty
                          ? 'Team B'
                          : controller.teamBName.value,
                      groupValue: controller.tossWonBy.value,
                      onChanged: (value) {
                        controller.setToss(value.toString(), '');
                      },
                    ),
                    Text('Team B', style: AppStyles.greyTextStyle()),
                  ],
                )),
            SizedBox(height: getHeight(220)),
            Center(
              child: CustomButton(
                title: 'Let\'s Get Sporty',
                onTap: () => _showTossDecisionDialog(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _teamSelection(String title, String team, BuildContext context) {
    return GestureDetector(
      onTap: () => _showTeamDialog(context, team),
      child: Column(
        children: [
          Text(title,
              style: AppStyles.greyTextStyle()
                  .copyWith(fontSize: 13.sp, color: kGreyShadeColor)),
          SizedBox(height: getHeight(15)),
          Obx(() {
            XFile? selectedImage = team == 'A'
                ? controller.teamAImage.value
                : controller.teamBImage.value;
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: selectedImage == null
                  ? Image.asset(
                      kTeamImg,
                      height: getHeight(74),
                      width: getWidth(73),
                    )
                  : Image.file(
                      File(selectedImage.path),
                      height: getHeight(74),
                      width: getWidth(73),
                      fit: BoxFit.cover,
                    ),
            );
          }),
          SizedBox(height: getHeight(15)),
          Obx(() {
            String teamName = team == 'A'
                ? controller.teamAName.value
                : controller.teamBName.value;
            return Text(
              teamName.isEmpty ? title : teamName,
              style: AppStyles.greyTextStyle()
                  .copyWith(fontSize: 13.sp, color: kGreyShadeColor),
            );
          }),
        ],
      ),
    );
  }

  _showMatchFormatDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: getWidth(302),
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(24), vertical: getHeight(22)),
            decoration: BoxDecoration(
                color: kWhiteColor, borderRadius: BorderRadius.circular(30)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: const BoxDecoration(
                          color: kBlackTextColor, shape: BoxShape.circle),
                      child: Icon(
                        Icons.close,
                        color: kWhiteColor,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: getHeight(8)),
                Text('Select Overs', style: AppStyles.blackTextStyle()),
                SizedBox(height: getHeight(16)),
                _oversSelectionRow(),
                SizedBox(height: getHeight(16)),
                Text('Select Format', style: AppStyles.blackTextStyle()),
                SizedBox(height: getHeight(16)),
                _formatSelectionRow(),
                SizedBox(height: getHeight(16)),
                Text('Ball Type', style: AppStyles.blackTextStyle()),
                SizedBox(height: getHeight(16)),
                _ballTypeSelectionRow(),
                SizedBox(height: getHeight(16)),
                Text('Wicket', style: AppStyles.blackTextStyle()),
                SizedBox(height: getHeight(14)),
                Text('10',
                    style:
                        AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
                SizedBox(height: getHeight(30)),
                Center(
                  child: CustomButton(
                    title: 'Proceed',
                    height: 36,
                    width: 164,
                    color: kRedColor,
                    borderRadius: 7,
                    onTap: () {
                      controller.setMatchFormat(
                        controller.matchFormat.value,
                        controller.overs.value,
                        controller.ballType.value,
                      );
                      Get.back();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _oversSelectionRow() {
    return Wrap(
      spacing: getWidth(8),
      runSpacing: getHeight(6),
      children: ['10', '20', '30', '40', '50', 'Test']
          .map((over) => Obx(() => _selectionContainer(
                label: over,
                isSelected: controller.overs.value == over,
                onTap: () {
                  controller.overs.value = over;
                },
              )))
          .toList(),
    );
  }

  Widget _formatSelectionRow() {
    return Wrap(
      spacing: getWidth(8),
      runSpacing: getHeight(6),
      children: ['T10', 'T20', 'Custom', 'One Day', 'Test Match']
          .map((format) => Obx(() => _selectionContainer(
                label: format,
                isSelected: controller.matchFormat.value == format,
                onTap: () {
                  controller.matchFormat.value = format;
                },
              )))
          .toList(),
    );
  }

  Widget _ballTypeSelectionRow() {
    return Wrap(
      spacing: getWidth(8),
      runSpacing: getHeight(6),
      children: ['Leather', 'Tennis']
          .map((ball) => Obx(() => _selectionContainer(
                label: ball,
                isSelected: controller.ballType.value == ball,
                onTap: () {
                  controller.ballType.value = ball;
                },
              )))
          .toList(),
    );
  }

  Widget _selectionContainer({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(9), vertical: getHeight(9)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? kPrimaryColor : kGreyColor,
          ),
          color: Colors.transparent,
        ),
        child: Text(
          label,
          style: AppStyles.blackTextStyle().copyWith(
              color: isSelected ? kPrimaryColor : kGreyColor, fontSize: 14.sp),
        ),
      ),
    );
  }

  _showTeamDialog(BuildContext context, String team) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: getWidth(302),
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(16), vertical: getHeight(21)),
            decoration: BoxDecoration(
                color: kWhiteColor, borderRadius: BorderRadius.circular(30)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: const BoxDecoration(
                          color: kBlackTextColor, shape: BoxShape.circle),
                      child: Icon(
                        Icons.close,
                        color: kWhiteColor,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: getHeight(8)),
                Center(
                    child:
                        Text('Select Team', style: AppStyles.blackTextStyle())),
                SizedBox(height: getHeight(15)),
                GestureDetector(
                  onTap: () => controller.pickTeamImage(team),
                  child: Center(
                    child: Obx(() {
                      XFile? selectedImage = team == 'A'
                          ? controller.teamAImage.value
                          : controller.teamBImage.value;
                      return CircleAvatar(
                        backgroundColor: kWhiteColor,
                        radius: 30,
                        backgroundImage: selectedImage == null
                            ? AssetImage(kTeam) as ImageProvider
                            : FileImage(File(selectedImage.path)),
                      );
                    }),
                  ),
                ),
                SizedBox(height: getHeight(7)),
                Center(
                  child: Text('Change Photo',
                      style:
                          AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
                ),
                SizedBox(height: getHeight(15)),
                Text('Team Name',
                    style:
                        AppStyles.blackTextStyle().copyWith(fontSize: 13.sp)),
                TextField(
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
                  decoration: InputDecoration(
                    hintText: 'Enter Team Name',
                    hintStyle:
                        AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
                    border: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                    enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                    focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: kGreyShade1Color)),
                  ),
                  onChanged: (value) {
                    controller.setTeamName(value, team);
                  },
                ),
                SizedBox(height: getHeight(35)),
                Center(
                  child: CustomButton(
                    height: 36,
                    width: 164,
                    color: kRedColor,
                    borderRadius: 7,
                    title: 'Proceed',
                    onTap: () => Get.back(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showTossDecisionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: getWidth(302),
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(24), vertical: getHeight(22)),
            decoration: BoxDecoration(
                color: kWhiteColor, borderRadius: BorderRadius.circular(30)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: const BoxDecoration(
                          color: kBlackTextColor, shape: BoxShape.circle),
                      child: Icon(
                        Icons.close,
                        color: kWhiteColor,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: getHeight(8)),
                Text('Decided to?', style: AppStyles.blackTextStyle()),
                SizedBox(height: getHeight(15)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomButton(
                      height: 32,
                      width: 39,
                      borderRadius: 8,
                      textColor: kGreyColor,
                      textSize: 14,
                      borderColor: kGreyColor,
                      color: Colors.transparent,
                      title: 'Bat',
                      onTap: () {
                        controller.setToss(controller.tossWonBy.value, 'Bat');
                        Get.back();
                        _validateAndProceed();
                      },
                    ),
                    SizedBox(width: getWidth(8)),
                    CustomButton(
                      height: 32,
                      width: 48,
                      title: 'Bowl',
                      borderColor: kGreyColor,
                      color: Colors.transparent,
                      textSize: 14,
                      textColor: kGreyColor,
                      borderRadius: 8,
                      onTap: () {
                        controller.setToss(controller.tossWonBy.value, 'Bowl');
                        Get.back();
                        _validateAndProceed();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _validateAndProceed() {
    if (controller.validateSelection()) {
      Get.toNamed(kMatchDetailsScreenRoute);
    } else {
      showCustomSnackbar(
          'Error', 'Please make sure all selections are complete.');
    }
  }
}
