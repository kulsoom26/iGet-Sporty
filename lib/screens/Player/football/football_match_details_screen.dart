import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/Player/football/controller/football_controller.dart';
import 'package:sporty_app/screens/Player/football/select_player_screen.dart';
import 'package:sporty_app/screens/Player/football/tabs/info_tab.dart';
import 'package:sporty_app/screens/Player/football/tabs/overview_tab.dart';
import 'package:sporty_app/screens/Player/football/tabs/players_tab.dart';
import 'package:sporty_app/screens/Player/football/tabs/stats_tab.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class FootballMatchDetailsScreen extends StatelessWidget {
  final FootballController controller = Get.find();

  FootballMatchDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: customAppBar(title: 'Match Details'),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(32)),
            Container(
              height: getHeight(75),
              padding: EdgeInsets.symmetric(
                horizontal: getWidth(9),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Obx(() {
                        return CircleAvatar(
                          backgroundImage: controller.teamAImage.value == null
                              ? AssetImage(kTeamImg)
                              : FileImage(
                                  File(controller.teamAImage.value!.path)),
                          radius: 20,
                        );
                      }),
                      SizedBox(height: getHeight(4)),
                      Obx(() => Text(
                            controller.teamAName.value,
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontSize: 15.sp)
                                .copyWith(),
                          )),
                    ],
                  ),
                  Column(
                    children: [
                      Obx(() => Text(
                            '${controller.teamAScore.value} - ${controller.teamBScore.value}',
                            style: AppStyles.blackTextStyle()
                                .copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600)
                                .copyWith(),
                          )),
                      SizedBox(height: getHeight(16)),
                      Obx(() => Text(
                            controller.validateTeams()
                                ? controller.matchTimer.value
                                : 'Timer',
                            style: AppStyles.greyTextStyle()
                                .copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w600)
                                .copyWith(),
                          )),
                    ],
                  ),
                  Column(
                    children: [
                      Obx(() {
                        return CircleAvatar(
                          backgroundImage: controller.teamBImage.value == null
                              ? AssetImage(kTeamImg)
                              : FileImage(
                                  File(controller.teamBImage.value!.path)),
                          radius: 20,
                        );
                      }),
                      SizedBox(height: getHeight(4)),
                      Obx(() => Text(
                            controller.teamBName.value,
                            style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 15.sp,
                            ),
                          )),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(13)),
            Obx(() => controller.validateTeams()
                ? Center(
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
                          Tab(text: 'Playing XI'),
                          Tab(text: 'Info'),
                        ],
                      ),
                    ),
                  )
                : const SizedBox()),
            Obx(() => !controller.validateTeams()
                ? const Spacer()
                : const SizedBox.shrink()),
            Expanded(
              child: TabBarView(
                children: [
                  Obx(() {
                    if (!controller.validateTeams()) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(30), vertical: getHeight(11)),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Obx(() {
                                      return CircleAvatar(
                                        backgroundImage:
                                            controller.teamAImage.value == null
                                                ? AssetImage(kTeamImg)
                                                : FileImage(File(controller
                                                    .teamAImage.value!.path)),
                                        radius: 20,
                                      );
                                    }),
                                    SizedBox(height: getHeight(28)),
                                    CustomButton(
                                      height: 36,
                                      width: 91,
                                      borderRadius: 7,
                                      title: 'Select',
                                      color: kPrimaryColor,
                                      onTap: () {
                                        controller.selectedTeam.value =
                                            controller.teamAName.value;

                                        Get.to(() => SelectPlayerScreen(
                                              isTeamA: true,
                                            ));
                                      },
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Obx(() {
                                      return CircleAvatar(
                                        backgroundImage:
                                            controller.teamAImage.value == null
                                                ? AssetImage(kTeamImg)
                                                : FileImage(File(controller
                                                    .teamBImage.value!.path)),
                                        radius: 20,
                                      );
                                    }),
                                    SizedBox(height: getHeight(28)),
                                    CustomButton(
                                      height: 36,
                                      width: 91,
                                      title: 'Select',
                                      borderRadius: 7,
                                      color: kRedColor,
                                      onTap: () {
                                        controller.selectedTeam.value =
                                            controller.teamBName.value;
                                        Get.to(() => SelectPlayerScreen(
                                              isTeamA: false,
                                            ));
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
                      controller.startMatchTimer();
                      return FootballlOverviewTab();
                    }
                  }),
                  StatTab(),
                  PlayersTab(),
                  FootballInfoTab(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
