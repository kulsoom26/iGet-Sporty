import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/screens/Player/football/controller/football_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class FootballInfoTab extends StatelessWidget {
  final FootballController controller = Get.find();

  FootballInfoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: getHeight(42)),
            _buildMatchInfo('Host', 'Alpha'),
            _buildMatchInfo('Format', controller.matchFormat.value),
            _buildMatchInfo('Ball Type', controller.ballType.value),
            _buildMatchInfo('Playing', '10'),
            _buildMatchInfo('Duration', "${controller.duration.value} mins"),
            _buildMatchInfo(
                'Kick OFF', controller.kickOff.value.toUpperCase()),
          ],
        ),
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
