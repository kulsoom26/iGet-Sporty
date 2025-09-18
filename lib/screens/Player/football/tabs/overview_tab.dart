import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/screens/Player/football/controller/football_controller.dart';
import 'package:sporty_app/screens/Player/football/select_player_screen.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class FootballlOverviewTab extends StatefulWidget {
  const FootballlOverviewTab({super.key});

  @override
  State<FootballlOverviewTab> createState() => _FootballlOverviewTabState();
}

class _FootballlOverviewTabState extends State<FootballlOverviewTab> {
  late FootballController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find();
  }

  @override
  Widget build(BuildContext context) {
    return _buildMatchUI(context);
  }

  Widget _buildMatchUI(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: getHeight(31)),
        _buildEventLogUI(context),
        SizedBox(height: getHeight(179)),
        _buildScoreInputUI(context),
        SizedBox(height: getHeight(40)),
      ],
    );
  }

  Widget _buildScoreInputUI(BuildContext context) {
    return Column(
      children: [
        Text('Implement Updates Here', style: AppStyles.blackTextStyle()),
        SizedBox(height: getHeight(16)),
        SizedBox(
          height: getHeight(147),
          width: getWidth(350),
          child: Table(
            border: const TableBorder.symmetric(
                inside: BorderSide(color: kGreyColor)),
            children: [
              _buildScoreInputRow(
                  ['Throw', 'Corner', 'Assist', 'Tackle', 'Free Kick'],
                  context),
              _buildScoreInputRow(
                  ['', 'Penalty', 'Out', kSubstitueIcon, ''], context),
              _buildScoreInputRow(['Foul', '', 'Goal', '', kUndoIcon], context),
            ],
          ),
        ),
      ],
    );
  }

  TableRow _buildScoreInputRow(List<dynamic> values, BuildContext context) {
    return TableRow(
      children: values.map((value) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: getHeight(15)),
          child: Center(
            child: value is String && value.contains('.png')
                ? GestureDetector(
                    onTap: () {
                      if (value.contains('substitute.png')) {
                        showEventDialog(context, 'Substitute');
                      }
                    },
                    child: Image.asset(
                      value,
                      height: getHeight(15),
                      width: getWidth(17),
                    ),
                  )
                : InkWell(
                    onTap: () {
                      if (value.isNotEmpty) {
                        showEventDialog(context, value);
                      }
                    },
                    child: Text(
                      value,
                      style: value == 'Goal'
                          ? AppStyles.blackTextStyle()
                              .copyWith(fontSize: 17.sp, color: kRedColor)
                          : AppStyles.blackTextStyle()
                              .copyWith(fontSize: 17.sp),
                    ),
                  ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEventLogUI(BuildContext context) {
    return Obx(() {
      return ListView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.eventLogs.length,
        itemBuilder: (context, index) {
          var event = controller.eventLogs[index];
          return Container(
            width: getWidth(369),
            margin: EdgeInsets.symmetric(
                horizontal: getWidth(6), vertical: getHeight(5)),
            padding: EdgeInsets.only(
              left: getWidth(10),
              right: getWidth(22),
            ),
            decoration: BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                      offset: const Offset(0, 0),
                      spreadRadius: 0,
                      blurRadius: 10,
                      color: kGreyShade9Color.withOpacity(0.25))
                ]),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              minVerticalPadding: getHeight(20),
              title: Row(
                children: [
                  Text(
                    '{${event.eventType}} ',
                    style: AppStyles.greyTextStyle(),
                  ),
                  Text(
                    event.player == ''
                        ? (event.team == 'A'
                            ? controller.teamAName.value
                            : controller.teamBName.value)
                        : event.player!,
                    style: AppStyles.blackTextStyle(),
                  ),
                ],
              ),
              trailing: Text(
                ' ${event.time}',
                style: AppStyles.greyTextStyle().copyWith(color: kRedColor),
              ),
            ),
          );
        },
      );
    });
  }

  void showEventDialog(BuildContext context, String eventType) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            insetPadding: EdgeInsets.zero,
            child: Container(
              width: getWidth(375),
              padding: EdgeInsets.symmetric(
                  horizontal: getWidth(12), vertical: getHeight(15)),
              decoration: BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: getWidth(16),
                      ),
                      Text(eventType,
                          style: AppStyles.blackTextStyle()
                              .copyWith(fontSize: 18.sp)),
                      InkWell(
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
                    ],
                  ),
                  if (eventType == 'Foul') ...[
                    SizedBox(height: getHeight(16)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Obx(() => _foulOptionButton('Warning',
                                controller.selectedFoulType.value ?? '',
                                (value) {
                              controller.setFoulType(value);
                            })),
                        SizedBox(width: getWidth(10)),
                        Obx(() => _foulOptionButton('Yellow Card',
                                controller.selectedFoulType.value ?? '',
                                (value) {
                              controller.setFoulType(value);
                            })),
                        SizedBox(width: getWidth(10)),
                        Obx(() => _foulOptionButton('Red Card',
                                controller.selectedFoulType.value ?? '',
                                (value) {
                              controller.setFoulType(value);
                            })),
                      ],
                    ),
                  ],
                  SizedBox(height: getHeight(34)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Obx(() {
                              return CircleAvatar(
                                backgroundImage:
                                    controller.teamAImage.value == null
                                        ? AssetImage(kTeamImg)
                                        : FileImage(File(
                                            controller.teamAImage.value!.path)),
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
                                if (eventType == 'Out' ||
                                    eventType == 'Penalty') {
                                  Get.to(() => SelectPlayerScreen(
                                        isTeamA: true,
                                        isPlaying: true,
                                        eventType: eventType,
                                      ));
                                } else if (eventType == 'Foul' &&
                                    controller.selectedFoulType.value == null) {
                                  showCustomSnackbar(
                                      'Error', 'Please select a foul type');
                                } else if (eventType == 'Foul') {
                                  Get.find<FootballController>()
                                      .logEvent(eventType, 'A');
                                  Get.back();
                                } else if (eventType == 'Substitute') {
                                  Get.to(() => SelectPlayerScreen(
                                        isTeamA: true,
                                        isPlaying: true,
                                        eventType: eventType,
                                        isSubstitute: true,
                                      ));
                                } else {
                                  Get.find<FootballController>()
                                      .logEvent(eventType, 'A');
                                  Get.back();
                                }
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
                                        : FileImage(File(
                                            controller.teamBImage.value!.path)),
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
                                if (eventType == 'Out' ||
                                    eventType == 'Penalty') {
                                  Get.to(() => SelectPlayerScreen(
                                        isTeamA: false,
                                        isPlaying: true,
                                        eventType: eventType,
                                      ));
                                } else if (eventType == 'Foul' &&
                                    controller.selectedFoulType.value == null) {
                                  showCustomSnackbar(
                                      'Error', 'Please select a foul type');
                                } else if (eventType == 'Foul') {
                                  Get.find<FootballController>()
                                      .logEvent(eventType, 'B');
                                  Get.back();
                                } else if (eventType == 'Substitute') {
                                  Get.to(() => SelectPlayerScreen(
                                        isTeamA: false,
                                        isPlaying: true,
                                        eventType: eventType,
                                        isSubstitute: true,
                                      ));
                                } else {
                                  Get.find<FootballController>()
                                      .logEvent(eventType, 'B');
                                  Get.back();
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: getHeight(20)),
                ],
              ),
            ),
          );
        });
  }

  Widget _foulOptionButton(
      String label, String selectedFoulType, Function(String) onSelected) {
    return GestureDetector(
      onTap: () => onSelected(label),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
              color: selectedFoulType == label ? kPrimaryColor : kGreyColor),
          borderRadius: BorderRadius.circular(8),
          color: kWhiteColor,
        ),
        padding: EdgeInsets.symmetric(
            vertical: getHeight(9), horizontal: getWidth(9)),
        child: Text(
          label,
          style: AppStyles.blackTextStyle().copyWith(
              color: selectedFoulType == label ? kPrimaryColor : kGreyColor,
              fontSize: 14.sp),
        ),
      ),
    );
  }
}
