import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/dialogs.dart';
import 'package:sporty_app/screens/Player/cricket/controller/cricket_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class OverviewTab extends StatefulWidget {
  const OverviewTab({super.key});

  @override
  State<OverviewTab> createState() => _OverviewTabState();
}

class _OverviewTabState extends State<OverviewTab> {
  late CricketController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.currentBatters.isEmpty ||
          controller.currentBowler.value == null) {
        controller.selectBattingAndBowlingTeams();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => _buildMatchUI(context));
  }

  Widget _buildMatchUI(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          _buildScoreboard(),
          SizedBox(height: getHeight(25)),
          _buildMatchStats(),
          SizedBox(height: getHeight(25)),
          Padding(
            padding: EdgeInsets.only(left: getWidth(16)),
            child: Text(
              'Partnership: ${controller.partnershipRuns} (${controller.partnershipBalls})',
              style: AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: getHeight(16)),
          _buildBatsmanInfo(),
          SizedBox(height: getHeight(16)),
          const Divider(height: 0, color: kGreyShade1Color),
          SizedBox(height: getHeight(16)),
          _buildBowlerInfo(),
          SizedBox(height: getHeight(16)),
          const Divider(height: 0, color: kGreyShade1Color),
          SizedBox(height: getHeight(30)),
          _buildScoreInputUI(context),
        ],
      ),
    );
  }

  Widget _buildScoreboard() {
    int totalTeamRuns = controller.currentInnings.value == 1
        ? controller.totalFirstInningsRuns.value
        : controller.totalSecondInningsRuns.value;

    String battingTeamName = controller.getBattingTeamName();

    String inningsText =
        controller.currentInnings.value == 1 ? "1ST INNINGS" : "2ND INNINGS";
    return Column(
      children: [
        Text(battingTeamName, style: AppStyles.blackTextStyle()),
        SizedBox(height: getHeight(4)),
        Text(inningsText, style: AppStyles.greyTextStyle()),
        Container(
          height: getHeight(86),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(16), vertical: getHeight(16)),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: kGreyShade4Color),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Obx(() {
                    return CircleAvatar(
                      backgroundImage:
                          FileImage(File(controller.teamAImage.value!.path)),
                      radius: 15,
                    );
                  }),
                  SizedBox(height: getHeight(4)),
                  Obx(() => Text(
                        controller.teamAName.value,
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 14.sp)
                            .copyWith(
                                color: battingTeamName ==
                                        controller.teamAName.value
                                    ? kPrimaryColor
                                    : kBlackTextColor),
                      )),
                ],
              ),
              Row(
                children: [
                  Obx(() => Text(
                        controller.currentInnings.value == 1
                            ? '$totalTeamRuns-${controller.outs.length}'
                            : '${controller.totalFirstInningsRuns}-${controller.firstInningsOuts}',
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 20.sp),
                      )),
                  Text(
                    ' - ',
                    style: AppStyles.blackTextStyle().copyWith(fontSize: 20.sp),
                  ),
                  Obx(() => Text(
                        controller.currentInnings.value == 2
                            ? '$totalTeamRuns-${controller.outs.length}'
                            : '${controller.totalSecondInningsRuns}-${controller.secondInningsOuts}',
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 20.sp),
                      )),
                ],
              ),
              Column(
                children: [
                  Obx(() {
                    return CircleAvatar(
                      backgroundImage:
                          FileImage(File(controller.teamBImage.value!.path)),
                      radius: 15,
                    );
                  }),
                  SizedBox(height: getHeight(4)),
                  Obx(() => Text(
                        controller.teamBName.value,
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 14.sp)
                            .copyWith(
                                color: battingTeamName ==
                                        controller.teamBName.value
                                    ? kPrimaryColor
                                    : kBlackTextColor),
                      )),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMatchStats() {
    int totalTeamRuns =
        controller.currentBatters.fold(0, (sum, batter) => sum + batter.runs);
    double totalOversBowled = controller.totalOvers.value +
        (controller.ballsInCurrentOver.value / 6.0);

    double crr = totalOversBowled > 0 ? totalTeamRuns / totalOversBowled : 0.0;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(40)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Extras - 12",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
              Obx(() => Text(
                  "Overs - ${controller.totalOvers}.${controller.ballsInCurrentOver} / ${controller.overs}",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600))),
              Text("CRR - ${crr.toStringAsFixed(2)}",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
          if (controller.currentInnings.value == 2) ...[
            SizedBox(height: getHeight(6)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Target - ${controller.totalFirstInningsRuns.value}",
                    style: AppStyles.blackTextStyle().copyWith(
                        fontWeight: FontWeight.w600, color: kRedColor)),
                Obx(() => Text(
                    "Req RR - ${controller.requiredRunRate.toStringAsFixed(2)}",
                    style: AppStyles.blackTextStyle().copyWith(
                        fontWeight: FontWeight.w600, color: kRedColor))),
                Obx(() => Text(
                    "Need ${controller.requiredRuns.value} R off ${controller.remainingBalls.value}",
                    style: AppStyles.blackTextStyle().copyWith(
                        fontWeight: FontWeight.w600, color: kRedColor))),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBatsmanInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Column(
        children: [
          Container(
            padding:
                EdgeInsets.symmetric(horizontal: 0, vertical: getHeight(5)),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: kGreyShade4Color)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: getWidth(125),
                  child: Text("Batter",
                      style: AppStyles.blackTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          color: kGreyColor.withOpacity(0.5))),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("Run(Ball)",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("4s",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("6s",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("SR",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
              ],
            ),
          ),
          Obx(() => Column(
                children: controller.currentBatters.map((batter) {
                  return InkWell(
                      onTap: () {
                        controller.changeOnStrikeBatter(
                            controller.currentBatters.indexOf(batter));
                      },
                      child: _buildPlayerInfoRow(
                        isBowler: false,
                        playerName: batter.isOnStrike.value
                            ? '${batter.playerName} *'
                            : batter.playerName,
                        runs: batter.runs.toString(),
                        balls: batter.ballsFaced.toString(),
                        fours: batter.fours.toString(),
                        sixes: batter.sixes.toString(),
                        strikeRate: batter.strikeRate.toStringAsFixed(2),
                      ));
                }).toList(),
              )),
        ],
      ),
    );
  }

  Widget _buildBowlerInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Column(
        children: [
          Container(
            padding:
                EdgeInsets.symmetric(horizontal: 0, vertical: getHeight(5)),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: kGreyShade4Color)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: getWidth(125),
                  child: Text("Bowler",
                      style: AppStyles.blackTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          color: kGreyColor.withOpacity(0.5))),
                ),
                SizedBox(
                  width: getWidth(55),
                  child: Center(
                    child: Text("Overs(M)",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("R",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("W",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
                SizedBox(
                  width: getWidth(53),
                  child: Center(
                    child: Text("Eco",
                        style: AppStyles.blackTextStyle().copyWith(
                            fontWeight: FontWeight.w600,
                            color: kGreyColor.withOpacity(0.5))),
                  ),
                ),
              ],
            ),
          ),
          Obx(() => _buildPlayerInfoRow(
                isBowler: true,
                playerName: controller.currentBowler.value!.playerName,
                overs: controller.currentBowler.value!.overs.toString(),
                maidens: controller.currentBowler.value!.maidens.toString(),
                runsConceded:
                    controller.currentBowler.value!.runsConceded.toString(),
                wickets: controller.currentBowler.value!.wickets.toString(),
                economy: controller.currentBowler.value!.economy.toString(),
              )),
        ],
      ),
    );
  }

  Widget _buildPlayerInfoRow({
    required bool isBowler,
    required String playerName,
    String? runs,
    String? balls,
    String? fours,
    String? sixes,
    String? strikeRate,
    String? overs,
    String? maidens,
    String? runsConceded,
    String? wickets,
    String? economy,
  }) {
    if (isBowler) {
      return Container(
        padding: EdgeInsets.only(top: getHeight(10), bottom: getHeight(5)),
        child: Row(
          children: [
            SizedBox(
                width: getWidth(125),
                child: Text(playerName, style: AppStyles.blackTextStyle())),
            SizedBox(
              width: getWidth(53),
              child: Center(
                  child: Text('$overs ($maidens)',
                      style: AppStyles.blackTextStyle())),
            ),
            SizedBox(
              width: getWidth(53),
              child: Center(
                child: Text('$runsConceded', style: AppStyles.blackTextStyle()),
              ),
            ),
            SizedBox(
              width: getWidth(53),
              child: Center(
                child: Text('$wickets', style: AppStyles.blackTextStyle()),
              ),
            ),
            SizedBox(
              width: getWidth(53),
              child: Center(
                child: Text('$economy', style: AppStyles.blackTextStyle()),
              ),
            ),
          ],
        ),
      );
    } else {
      return Container(
        padding: EdgeInsets.only(top: getHeight(10), bottom: getHeight(5)),
        child: Row(
          children: [
            SizedBox(
              width: getWidth(125),
              child: Text(
                playerName,
                style: AppStyles.blackTextStyle(),
              ),
            ),
            SizedBox(
                width: getWidth(53),
                child: Center(
                    child: Text('$runs ($balls)',
                        style: AppStyles.blackTextStyle()))),
            SizedBox(
                width: getWidth(53),
                child: Center(
                    child: Text(fours!, style: AppStyles.blackTextStyle()))),
            SizedBox(
                width: getWidth(53),
                child: Center(
                    child: Text(sixes!, style: AppStyles.blackTextStyle()))),
            SizedBox(
                width: getWidth(53),
                child: Center(
                    child:
                        Text(strikeRate!, style: AppStyles.blackTextStyle()))),
          ],
        ),
      );
    }
  }

  Widget _buildScoreInputUI(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: getWidth(31)),
      child: Column(
        children: [
          Text('Implement Score Here', style: AppStyles.blackTextStyle()),
          SizedBox(height: getHeight(16)),
          SizedBox(
            height: getHeight(180),
            width: getWidth(313),
            child: Table(
              border: const TableBorder.symmetric(
                  inside: BorderSide(color: kGreyColor)),
              children: [
                _buildScoreInputRow(['1', '2', '3', '4', '6'], context),
                _buildScoreInputRow(['LB', 'Bye', 'Wide', 'NB', '.'], context),
                _buildScoreInputRow(
                    ['More', '', 'OUT', '', kUndoIcon], context),
              ],
            ),
          ),
          SizedBox(height: getHeight(44)),
          CustomButton(
            height: 36,
            width: 192,
            color: kRedColor,
            borderRadius: 7,
            title: 'Custom Score',
            onTap: () {},
          )
        ],
      ),
    );
  }

  TableRow _buildScoreInputRow(List<dynamic> values, BuildContext context) {
    return TableRow(
      children: values.map((value) {
        return GestureDetector(
          onTap: () {
            int score = int.tryParse(value) ?? 0;
            if (score > 0) {
              DialogHelper.showRunsDialog(
                context,
                score,
                (Point p) {},
              );
            } else {
              switch (value) {
                case 'LB':
                case 'Bye':
                case 'Wide':
                case 'NB':
                  DialogHelper.showExtrasDialog(context, value);
                  break;
                case 'OUT':
                  DialogHelper.showOutDialog(context);
                  break;
                case 'More':
                  DialogHelper.showMoreDialog(context);
                  break;
                default:
                  break;
              }
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: getHeight(16)),
            child: Center(
              child: value is String && value.contains('.png')
                  ? Image.asset(
                      value,
                      height: getHeight(15),
                      width: getWidth(17),
                    )
                  : Text(
                      value,
                      style: value == 'OUT'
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
}
