import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/models/football_player.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:sporty_app/screens/Player/football/controller/football_controller.dart';

class StatTab extends StatelessWidget {
  final FootballController controller = Get.find();

  StatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final teamAStats = controller.teamAStats.value;
      final teamBStats = controller.teamBStats.value;

      final statsList = [
        StatModel('Ball Possession (%)', 10, 90),
        StatModel('Corner Kick(s)', teamAStats.corners, teamBStats.corners),
        StatModel('Foul(s)', teamAStats.fouls, teamBStats.fouls),
        StatModel(
            'Yellow Card(s)', teamAStats.yellowCards, teamBStats.yellowCards),
        StatModel('Red Card(s)', teamAStats.redCards, teamBStats.redCards),
        StatModel('Throw-in(s)', teamAStats.throws, teamBStats.throws),
        StatModel('Crosse(s)', teamAStats.corners, teamBStats.corners),
        StatModel('Tackle(s)', teamAStats.tackles, teamBStats.tackles),
        StatModel('Free Kick(s)', teamAStats.freeKicks, teamBStats.freeKicks),
        StatModel('Assist(s)', teamAStats.assists, teamBStats.assists),
      ];

      return ListView.builder(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(22), vertical: getHeight(31)),
        itemCount: statsList.length,
        itemBuilder: (context, index) {
          final stat = statsList[index];
          return _buildStatRow(stat);
        },
      );
    });
  }

  Widget _buildStatRow(StatModel stat) {
    final total = stat.teamAValue + stat.teamBValue;

    final teamAProportion = total == 0 ? 0.5 : stat.teamAValue / total;
    final teamBProportion = total == 0 ? 0.5 : stat.teamBValue / total;

    final isTeamALarger = stat.teamAValue > stat.teamBValue;
    final isEqual = stat.teamAValue == stat.teamBValue;

    return Padding(
      padding: EdgeInsets.only(bottom: getHeight(26)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${stat.teamAValue}',
                style: AppStyles.blackTextStyle().copyWith(fontSize: 14.sp),
              ),
              Text(
                stat.title,
                style: AppStyles.blackTextStyle().copyWith(fontSize: 14.sp),
              ),
              Text(
                '${stat.teamBValue}',
                style: AppStyles.blackTextStyle().copyWith(fontSize: 14.sp),
              ),
            ],
          ),
          SizedBox(height: getHeight(4)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  Container(
                    height: getHeight(8),
                    width: getWidth(159),
                    decoration: BoxDecoration(
                      color: kGreyShade8Color,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  Container(
                    height: getHeight(8),
                    width: getWidth(159) * teamAProportion,
                    decoration: BoxDecoration(
                      color: isEqual
                          ? kPrimaryColor
                          : (isTeamALarger ? kRedColor : kPrimaryColor),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ],
              ),
              Stack(alignment: Alignment.centerLeft, children: [
                Container(
                  height: getHeight(8),
                  width: getWidth(159),
                  decoration: BoxDecoration(
                    color: kGreyShade8Color,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                Container(
                  height: getHeight(8),
                  width: getWidth(159) * teamBProportion,
                  decoration: BoxDecoration(
                    color: isEqual
                        ? kPrimaryColor
                        : (!isTeamALarger ? kRedColor : kPrimaryColor),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ])
            ],
          ),
        ],
      ),
    );
  }
}
