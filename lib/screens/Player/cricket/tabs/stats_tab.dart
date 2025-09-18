import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/Player/cricket/controller/cricket_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class StatsTab extends StatefulWidget {
  const StatsTab({super.key});

  @override
  State<StatsTab> createState() => _StatsTabState();
}

class _StatsTabState extends State<StatsTab> {
  final CricketController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.selectedTeamStats.value = 'Team A';
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isMatchEnded.value) {
        return Column(
          children: [
            SizedBox(height: getHeight(25)),
            _buildTeamSwitchButtons(),
            SizedBox(height: getHeight(16)),
            Expanded(
              child: ListView(
                children: [
                  _buildBattingStats(),
                  SizedBox(height: getHeight(32)),
                  _buildBowlingStats(),
                  SizedBox(height: getHeight(32)),
                  _buildPartnerships(),
                ],
              ),
            ),
          ],
        );
      } else {
        return const Center(
          child:
              Text("Stats will be displayed after both innings are complete."),
        );
      }
    });
  }

  Widget _buildTeamSwitchButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => controller.selectedTeamStats.value = 'Team A',
          child: Container(
            decoration: BoxDecoration(
              color: controller.selectedTeamStats.value == 'Team A'
                  ? kPrimaryColor
                  : kWhiteColor,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: kPrimaryColor, width: 2),
            ),
            padding: EdgeInsets.symmetric(
                vertical: getHeight(10), horizontal: getWidth(16)),
            child: Text(
              'Team A',
              style: AppStyles.blackTextStyle().copyWith(
                color: controller.selectedTeamStats.value == 'Team A'
                    ? kWhiteColor
                    : kGreyColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        SizedBox(width: getWidth(6)),
        GestureDetector(
            onTap: () => controller.selectedTeamStats.value = 'Team B',
            child: Container(
              decoration: BoxDecoration(
                color: controller.selectedTeamStats.value == 'Team B'
                    ? kPrimaryColor
                    : kWhiteColor,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: kPrimaryColor, width: 2),
              ),
              padding: EdgeInsets.symmetric(
                  vertical: getHeight(10), horizontal: getWidth(16)),
              child: Text(
                'Team B',
                style: AppStyles.blackTextStyle().copyWith(
                  color: controller.selectedTeamStats.value == 'Team B'
                      ? kWhiteColor
                      : kGreyColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildBattingStats() {
    var batters = controller.selectedTeamStats.value == 'Team A'
        ? controller.firstInningsBatters
        : controller.secondInningsBatters;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DataTable(
            dataTextStyle: AppStyles.blackTextStyle()
                .copyWith(fontSize: 14.sp, fontWeight: FontWeight.w600),
            headingTextStyle: AppStyles.blackTextStyle().copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: kBlackColor.withOpacity(0.5)),
            dataRowHeight: getHeight(49),
            headingRowHeight: getHeight(30),
            showBottomBorder: false,
            horizontalMargin: 0,
            columnSpacing: getWidth(45),
            columns: const [
              DataColumn(label: Text('Batter')),
              DataColumn(label: Text('R')),
              DataColumn(label: Text('B')),
              DataColumn(label: Text('4s')),
              DataColumn(label: Text('6s')),
              DataColumn(label: Text('SR')),
            ],
            rows: batters.map((batter) {
              return DataRow(cells: [
                DataCell(Text(batter.playerName)),
                DataCell(Text(batter.runs.toString())),
                DataCell(Text(batter.ballsFaced.toString())),
                DataCell(Text(batter.fours.toString())),
                DataCell(Text(batter.sixes.toString())),
                DataCell(Text(batter.strikeRate.toStringAsFixed(2))),
              ]);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBowlingStats() {
    var bowlers = controller.selectedTeamStats.value == 'Team A'
        ? controller.firstInningsBowlers
        : controller.secondInningsBowlers;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bowling',
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp)),
          SizedBox(height: getHeight(16)),
          DataTable(
            dataTextStyle: AppStyles.blackTextStyle()
                .copyWith(fontSize: 14.sp, fontWeight: FontWeight.w600),
            headingTextStyle: AppStyles.blackTextStyle().copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: kBlackColor.withOpacity(0.5)),
            dataRowHeight: getHeight(49),
            headingRowHeight: getHeight(30),
            showBottomBorder: false,
            horizontalMargin: 0,
            columnSpacing: getWidth(45),
            columns: const [
              DataColumn(label: Text('Bowler')),
              DataColumn(label: Text('O')),
              DataColumn(label: Text('M')),
              DataColumn(label: Text('R')),
              DataColumn(label: Text('W')),
              DataColumn(label: Text('ER')),
            ],
            rows: bowlers.map((bowler) {
              return DataRow(cells: [
                DataCell(Text(bowler.playerName)),
                DataCell(Text(bowler.overs.toString())),
                DataCell(Text(bowler.maidens.toString())),
                DataCell(Text(bowler.runsConceded.toString())),
                DataCell(Text(bowler.wickets.toString())),
                DataCell(Text(bowler.economy.toStringAsFixed(2))),
              ]);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPartnerships() {
    var partnerships = controller.selectedTeamStats.value == 'Team A'
        ? controller.firstInningsPartnerships
        : controller.secondInningsPartnerships;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Partnerships',
              style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp)),
          SizedBox(height: getHeight(16)),
          ...partnerships.map((partnership) {
            double totalPartnershipRuns =
                partnership.partnershipRuns.toDouble();
            double totalPartnershipBalls =
                partnership.partnershipBalls.toDouble();

            double player1Runs = partnership.player1Runs.toDouble();
            double player1Balls = partnership.player1Balls.toDouble();
            double player2Runs = partnership.player2Runs.toDouble();
            double player2Balls = partnership.player2Balls.toDouble();

            if (player1Runs > totalPartnershipRuns) {
              player1Runs = totalPartnershipRuns - player2Runs;
            } else if (player2Runs > totalPartnershipRuns) {
              player2Runs = totalPartnershipRuns - player1Runs;
            }

            if (player1Balls > totalPartnershipBalls) {
              player1Balls = totalPartnershipBalls - player2Balls;
            } else if (player2Balls > totalPartnershipBalls) {
              player2Balls = totalPartnershipBalls - player1Balls;
            }
            double totalWidth = getWidth(89);
            double player1Width = totalPartnershipRuns > 0
                ? (player1Runs / totalPartnershipRuns) * totalWidth
                : 0;
            double player2Width = totalPartnershipRuns > 0
                ? (player2Runs / totalPartnershipRuns) * totalWidth
                : 0;

            return Padding(
              padding: EdgeInsets.only(bottom: getHeight(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${partnership.player1Name} ',
                        style: AppStyles.blackTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: kBlackColor.withOpacity(0.7),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            '${partnership.player1Runs} ',
                            style: AppStyles.blackTextStyle().copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            '${partnership.player1Balls}',
                            style: AppStyles.blackTextStyle().copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.sp,
                              color: kBlackColor.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: getWidth(8)),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${partnership.partnershipRuns} ',
                            style: AppStyles.blackTextStyle().copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            '${partnership.partnershipBalls}',
                            style: AppStyles.blackTextStyle().copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.sp,
                              color: kBlackColor.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: totalWidth * 2 + getWidth(4),
                        height: getHeight(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Stack(
                              alignment: Alignment.centerRight,
                              children: [
                                Container(
                                  width: totalWidth,
                                  height: getHeight(8),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(100),
                                      bottomLeft: Radius.circular(100),
                                    ),
                                    color: kGreyShade8Color,
                                  ),
                                ),
                                Container(
                                  width: player1Width,
                                  height: getHeight(8),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(100),
                                      bottomLeft: Radius.circular(100),
                                    ),
                                    color: kPrimaryColor,
                                  ),
                                ),
                              ],
                            ),
                            Stack(
                              alignment: Alignment.centerLeft,
                              children: [
                                Container(
                                  width: totalWidth,
                                  height: getHeight(8),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(100),
                                      bottomRight: Radius.circular(100),
                                    ),
                                    color: kGreyShade8Color,
                                  ),
                                ),
                                Container(
                                  width: player2Width,
                                  height: getHeight(8),
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(100),
                                      bottomRight: Radius.circular(100),
                                    ),
                                    color: kRedColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getWidth(8)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${partnership.player2Name} ',
                        style: AppStyles.blackTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: kBlackColor.withOpacity(0.7),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${partnership.player2Runs} ',
                            style: AppStyles.blackTextStyle().copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            '${partnership.player2Balls}',
                            style: AppStyles.blackTextStyle().copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.sp,
                              color: kBlackColor.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
