import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/Player/cricket/controller/cricket_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class InfoTab extends StatelessWidget {
  final CricketController controller = Get.find();

  InfoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: getHeight(30)),
            _buildTeamsAndScore(),
            SizedBox(height: getHeight(47)),
            _buildMatchInfo('Host', 'Alpha'),
            _buildMatchInfo('Format', controller.matchFormat.value),
            _buildMatchInfo('Ball Type', controller.ballType.value),
            _buildMatchInfo('Playing', '11 per side'),
            _buildMatchInfo('Overs', controller.overs.value),
            _buildMatchInfo('Toss Won By',
                '${controller.tossWonBy.value} (${controller.tossDecision.value.toUpperCase()})'),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamsAndScore() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Obx(() {
                return CircleAvatar(
                  backgroundImage: controller.teamAImage.value == null
                      ? AssetImage(kTeamImg)
                      : FileImage(File(controller.teamAImage.value!.path)),
                  radius: 30,
                );
              }),
              SizedBox(height: getHeight(8)),
              Obx(() => Text(controller.teamAName.value,
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor, fontSize: 14.sp))),
            ],
          ),
          Column(
            children: [
              Image.asset(kVSIcon, height: getHeight(50), width: getWidth(50)),
              Text('1 - 0',
                  style: AppStyles.blackTextStyle().copyWith(
                      color: kPrimaryColor,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700)),
            ],
          ),
          Column(
            children: [
              Obx(() {
                return CircleAvatar(
                  backgroundImage: controller.teamBImage.value == null
                      ? AssetImage(kTeamImg)
                      : FileImage(File(controller.teamBImage.value!.path)),
                  radius: 30,
                );
              }),
              SizedBox(height: getHeight(8)),
              Obx(() => Text(controller.teamBName.value,
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor, fontSize: 14.sp))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMatchInfo(String title, String value) {
    return Container(
      height: getHeight(51),
      width: double.infinity,
      padding: EdgeInsets.only(bottom: getHeight(6)),
      margin: EdgeInsets.only(top: getHeight(10)),
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: kGreyShade1Color))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.blackTextStyle()),
          Text(value, style: AppStyles.greyTextStyle()),
        ],
      ),
    );
  }
}
