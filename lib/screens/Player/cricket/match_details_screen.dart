import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/screens/Player/cricket/controller/cricket_controller.dart';
import 'package:sporty_app/screens/Player/cricket/select_batsman_screen.dart';
import 'package:sporty_app/screens/Player/cricket/select_bowler_screen.dart';
import 'package:sporty_app/screens/Player/cricket/tabs/info_tab.dart';
import 'package:sporty_app/screens/Player/cricket/tabs/overview_tab.dart';
import 'package:sporty_app/screens/Player/cricket/tabs/squad_tab.dart';
import 'package:sporty_app/screens/Player/cricket/tabs/stats_tab.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class MatchDetailsScreen extends StatelessWidget {
  final CricketController controller = Get.find();

  MatchDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: customAppBar(title: 'Match Details'),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(24)),
            Center(
              child: SizedBox(
                height: getHeight(50),
                width: double.infinity,
                child: TabBar(
                  dividerColor: kWhiteColor,
                  labelColor: kBlackTextColor,
                  unselectedLabelColor: kGreyColor,
                  indicatorColor: kPrimaryColor,
                  labelStyle: AppStyles.blackTextStyle(),
                  padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
                  tabs: const [
                    Tab(text: 'Overview'),
                    Tab(text: 'Stats'),
                    Tab(text: 'Squad'),
                    Tab(text: 'Info'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: getHeight(25)),
                      Obx(() => !controller.validateTeams()
                          ? Container(
                              height: getHeight(86),
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(16),
                                  vertical: getHeight(16)),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: kGreyShade4Color),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () => controller.selectedTeam.value =
                                        controller.teamAName.value,
                                    child: Column(
                                      children: [
                                        Obx(() {
                                          return CircleAvatar(
                                            backgroundImage:
                                                controller.teamAImage.value ==
                                                        null
                                                    ? AssetImage(kTeamImg)
                                                    : FileImage(File(controller
                                                        .teamAImage
                                                        .value!
                                                        .path)),
                                            radius: 15,
                                          );
                                        }),
                                        SizedBox(height: getHeight(4)),
                                        Obx(() => Text(
                                              controller.teamAName.value,
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(fontSize: 14.sp)
                                                  .copyWith(
                                                      color: controller
                                                                  .selectedTeam
                                                                  .value ==
                                                              controller
                                                                  .teamAName
                                                                  .value
                                                          ? kPrimaryColor
                                                          : kBlackTextColor),
                                            )),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => controller.selectedTeam.value =
                                        controller.teamBName.value,
                                    child: Column(
                                      children: [
                                        Obx(() {
                                          return CircleAvatar(
                                            backgroundImage:
                                                controller.teamBImage.value ==
                                                        null
                                                    ? AssetImage(kTeamImg)
                                                    : FileImage(File(controller
                                                        .teamBImage
                                                        .value!
                                                        .path)),
                                            radius: 15,
                                          );
                                        }),
                                        SizedBox(height: getHeight(4)),
                                        Obx(() => Text(
                                              controller.teamBName.value,
                                              style: AppStyles.blackTextStyle()
                                                  .copyWith(
                                                      fontSize: 14.sp,
                                                      color: controller
                                                                  .selectedTeam
                                                                  .value ==
                                                              controller
                                                                  .teamBName
                                                                  .value
                                                          ? kPrimaryColor
                                                          : kBlackTextColor),
                                            )),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox.shrink()),
                      Obx(() => !controller.validateTeams()
                          ? const Spacer()
                          : const SizedBox.shrink()),
                      Obx(() {
                        if (!controller.validateTeams()) {
                          return Container(
                            height: getHeight(240),
                            padding: EdgeInsets.symmetric(
                                horizontal: getWidth(30),
                                vertical: getHeight(11)),
                            decoration: const BoxDecoration(
                              border: Border(
                                top: BorderSide(color: kGreyShade1Color),
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Select Players',
                                  style: AppStyles.blackTextStyle(),
                                ),
                                SizedBox(height: getHeight(30)),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      children: [
                                        Image.asset(
                                          kBatter,
                                          height: getHeight(61),
                                          width: getWidth(59),
                                        ),
                                        SizedBox(height: getHeight(28)),
                                        CustomButton(
                                          height: 36,
                                          width: 91,
                                          borderRadius: 7,
                                          title: 'Select',
                                          color: kPrimaryColor,
                                          onTap: () {
                                            if (controller
                                                .selectedTeam.isEmpty) {
                                              showCustomSnackbar('Error',
                                                  'Please select one team to select players for that team');
                                            } else {
                                              Get.to(
                                                  () => SelectBatsmanScreen());
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Image.asset(
                                          kBowler,
                                          height: getHeight(61),
                                          width: getWidth(59),
                                        ),
                                        SizedBox(height: getHeight(28)),
                                        CustomButton(
                                          height: 36,
                                          width: 91,
                                          title: 'Select',
                                          borderRadius: 7,
                                          color: kRedColor,
                                          onTap: () {
                                            if (controller
                                                .selectedTeam.isEmpty) {
                                              showCustomSnackbar('Error',
                                                  'Please select one team to select players for that team');
                                            } else {
                                              Get.to(
                                                  () => SelectBowlerScreen());
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        } else {
                          return OverviewTab();
                        }
                      }),
                    ],
                  ),
                  StatsTab(),
                  SquadTab(),
                  InfoTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
