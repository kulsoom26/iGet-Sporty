import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/Player/cricket/controller/cricket_controller.dart';
import 'package:sporty_app/screens/Player/cricket/select_batsman_screen.dart';
import 'package:sporty_app/screens/Player/cricket/select_bowler_screen.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class DialogHelper {
  static void showRunsDialog(
      BuildContext context, int runs, Function(Point p) onTap) {
    showDialog(
      context: context,
      builder: (_) {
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
            child: RunDirectionSelector(runs: runs, onTap: onTap),
          ),
        );
      },
    );
  }

  static void showExtrasDialog(BuildContext context, String type) {
    final CricketController controller = Get.find();
    List<String> options = [];
    if (type == 'LB') {
      options = ['1 LB', '2 LB', '3 LB', '4 LB', '5 LB', '6 LB', '7 LB'];
    } else if (type == 'Bye') {
      options = ['1 B', '2 B', '3 B', '4 B', '5 B', '6 B', '7 B'];
    } else if (type == 'Wide') {
      options = ['WD', '1+WD', '2+WD', '3+WD', '4+WD'];
    } else if (type == 'NB') {
      options = [
        'NB',
        '1 NB',
        '2 NB',
        '3 NB',
        '4 NB',
        '5 NB',
        '6 NB',
        '7 NB',
        'Leg Byes',
        'Byes'
      ];
    }

    showDialog(
      context: context,
      builder: (_) {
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(type,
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
                SizedBox(height: getHeight(10)),
                SizedBox(
                  width: getWidth(261),
                  child: Padding(
                    padding: EdgeInsets.only(right: getWidth(18)),
                    child: Wrap(
                      spacing: getWidth(10),
                      runSpacing: getHeight(10),
                      children: options.map((option) {
                        return GestureDetector(
                          onTap: () {
                            Get.back();

                            int extraRuns =
                                int.tryParse(option.split(' ').first) ?? 0;
                            controller.updateExtras(type, extraRuns, context);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: getWidth(9),
                                vertical: getHeight(9)),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: kGreyColor,
                              ),
                              color: Colors.transparent,
                            ),
                            child: Text(
                              option,
                              style: AppStyles.greyTextStyle()
                                  .copyWith(fontSize: 14.sp),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showOutDialog(BuildContext context) {
    final CricketController controller = Get.find();
    List<String> dismissals = [
      'Bowled',
      'Catch',
      'Stumped',
      'LBW',
      'Run out',
      'Hit wicket'
    ];

    showDialog(
      context: context,
      builder: (_) {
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('OUT',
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
                SizedBox(height: getHeight(10)),
                SizedBox(
                  width: getWidth(261),
                  child: Padding(
                    padding: EdgeInsets.only(right: getWidth(18)),
                    child: Wrap(
                      spacing: getWidth(10),
                      runSpacing: getHeight(10),
                      children: dismissals.map((dismissal) {
                        return GestureDetector(
                          onTap: () {
                            controller.markBatterOut();
                            Get.back();

                            DialogHelper.showPlayerSelectionDialog(
                                context, 'Batsman', dismissal);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: getWidth(9),
                                vertical: getHeight(9)),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: kGreyColor,
                              ),
                              color: Colors.transparent,
                            ),
                            child: Text(
                              dismissal,
                              style: AppStyles.greyTextStyle()
                                  .copyWith(fontSize: 14.sp),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showPlayerSelectionDialog(
      BuildContext context, String type, String dismissalReason) {
    showDialog(
      context: context,
      builder: (_) {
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Select $type',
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
                SizedBox(height: getHeight(15)),
                Image.asset(
                  type == 'Batsman' ? kBatter : kBowler,
                  height: getHeight(30),
                  width: getWidth(30),
                ),
                SizedBox(height: getHeight(15)),
                GestureDetector(
                  onTap: () {
                    Get.back();
                    type == 'Batsman'
                        ? Get.to(() => SelectBatsmanScreen(
                              isPlaying: true,
                              dismissalReason: dismissalReason,
                            ))
                        : Get.to(() => SelectBowlerScreen(
                              isPlaying: true,
                            ));
                  },
                  child: Container(
                    height: getHeight(36),
                    width: getWidth(91),
                    decoration: BoxDecoration(
                      color: type == 'Batsman' ? kPrimaryColor : kRedColor,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Center(
                      child: Text(
                        'Select',
                        style: AppStyles.whiteTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showMoreDialog(BuildContext context) {
    final CricketController controller = Get.find();
    showDialog(
      context: context,
      builder: (_) {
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('MORE',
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
                SizedBox(height: getHeight(10)),
                Wrap(
                  spacing: getWidth(10),
                  runSpacing: getHeight(10),
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        // Handle Abandon
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(9), vertical: getHeight(9)),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: kGreyColor,
                          ),
                          color: Colors.transparent,
                        ),
                        child: Text(
                          'Abandon',
                          style: AppStyles.greyTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        controller.endInnings(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(9), vertical: getHeight(9)),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: kGreyColor,
                          ),
                          color: Colors.transparent,
                        ),
                        child: Text(
                          'End Innings',
                          style: AppStyles.greyTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        // Handle Break
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(9), vertical: getHeight(9)),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: kGreyColor,
                          ),
                          color: Colors.transparent,
                        ),
                        child: Text(
                          'Break',
                          style: AppStyles.greyTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                      ),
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

  static void showEndIningsDialog(BuildContext context,
      {Function()? endInnings}) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: getWidth(375),
            height: getHeight(218),
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(12), vertical: getHeight(15)),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: getHeight(16),
                        width: getWidth(16),
                        decoration: const BoxDecoration(
                            color: kWhiteColor, shape: BoxShape.circle),
                        child: Icon(
                          Icons.close,
                          color: kPrimaryColor,
                          size: 15.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(47)),
                Padding(
                  padding: EdgeInsets.only(left: getWidth(90)),
                  child: Wrap(
                    spacing: getWidth(10),
                    runSpacing: getHeight(10),
                    children: [
                      GestureDetector(
                        onTap: endInnings,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: getWidth(9), vertical: getHeight(9)),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: kWhiteColor,
                            ),
                            color: Colors.transparent,
                          ),
                          child: Text(
                            'End Innings',
                            style: AppStyles.whiteTextStyle()
                                .copyWith(fontSize: 14.sp),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: getWidth(9), vertical: getHeight(9)),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: kWhiteColor,
                            ),
                            color: Colors.transparent,
                          ),
                          child: Text(
                            'Undo',
                            style: AppStyles.whiteTextStyle()
                                .copyWith(fontSize: 14.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showMatchEndedSheet(BuildContext context) {
    String resultText;
    final CricketController controller = Get.find();
    if (controller.totalSecondInningsRuns.value >
        controller.totalFirstInningsRuns.value) {
      // Batting team in the second innings won
      int wicketsLeft = 10 - controller.outs.length;
      resultText =
          '${controller.getBattingTeamName()} won the match by $wicketsLeft wickets, Congratulations\non this great victory!';
    } else {
      // Bowling team won by restricting the batting team in the second innings
      int runsMargin = controller.totalFirstInningsRuns.value -
          controller.totalSecondInningsRuns.value;
      String bowlingTeamName =
          controller.getBattingTeamName() == controller.teamAName.value
              ? controller.teamBName.value
              : controller.teamAName.value;
      resultText =
          '$bowlingTeamName won the match by $runsMargin runs, Congratulations on this great victory!';
    }

    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          width: double.infinity,
          height: getHeight(200),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(12), vertical: getHeight(15)),
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: getWidth(15)),
                  Text('Match Ended', style: AppStyles.whiteTextStyle()),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      height: getHeight(16),
                      width: getWidth(16),
                      decoration: const BoxDecoration(
                          color: kWhiteColor, shape: BoxShape.circle),
                      child: Icon(
                        Icons.close,
                        color: kPrimaryColor,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(29)),
              Center(
                child: Text(resultText,
                    textAlign: TextAlign.center,
                    style: AppStyles.whiteTextStyle()),
              ),
              SizedBox(height: getHeight(31)),
              Center(
                child: Wrap(
                  spacing: getWidth(10),
                  runSpacing: getHeight(10),
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(9), vertical: getHeight(9)),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: kWhiteColor,
                          ),
                          color: Colors.transparent,
                        ),
                        child: Text(
                          'End Innings',
                          style: AppStyles.whiteTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(9), vertical: getHeight(9)),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: kWhiteColor,
                          ),
                          color: Colors.transparent,
                        ),
                        child: Text(
                          'Undo',
                          style: AppStyles.whiteTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class RunDirectionSelector extends StatefulWidget {
  final int runs;
  final Function(Point p) onTap;

  const RunDirectionSelector({
    super.key,
    required this.runs,
    required this.onTap,
  });

  @override
  _RunDirectionSelectorState createState() => _RunDirectionSelectorState();
}

class _RunDirectionSelectorState extends State<RunDirectionSelector> {
  Offset? arrowPosition;
  final CricketController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${widget.runs} RUNS',
                style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp)),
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
        SizedBox(height: getHeight(5)),
        GestureDetector(
          onTapDown: (TapDownDetails details) {
            setState(() {
              arrowPosition = details.localPosition;
            });
            widget.onTap(
                Point(details.localPosition.dx, details.localPosition.dy));
            controller.updateScore(widget.runs, context);
            Get.back();
          },
          child: Stack(
            children: [
              Image.asset(
                kGroundImg,
                height: getHeight(226),
                width: getWidth(226),
              ),
              if (arrowPosition != null)
                Positioned(
                  left: arrowPosition!.dx - 10,
                  top: arrowPosition!.dy - 10,
                  child: Transform.rotate(
                    angle: _calculateAngle(arrowPosition!),
                    child: Image.asset(
                      kArrowImg,
                      height: getHeight(88),
                      width: getWidth(105),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  double _calculateAngle(Offset position) {
    double centerX = getWidth(226) / 2;
    double centerY = getHeight(226) / 2;
    double dx = position.dx - centerX;
    double dy = position.dy - centerY;
    return atan2(dy, dx) + (pi / 2);
  }
}
