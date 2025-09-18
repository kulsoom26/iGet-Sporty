import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/screens/Player/football/controller/football_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PlayersTab extends StatefulWidget {
  const PlayersTab({super.key});

  @override
  State<PlayersTab> createState() => _PlayersTabState();
}

class _PlayersTabState extends State<PlayersTab> {
  final FootballController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.selectedTeamPlayers.value = 'Team A';
    controller.displayedPlayers.value = controller.teamAPlayers;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          SizedBox(height: getHeight(30)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  controller.selectedTeamPlayers.value = 'Team A';
                  controller.displayedPlayers.value = controller.teamAPlayers;
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: controller.selectedTeamPlayers.value == 'Team A'
                          ? kPrimaryColor
                          : kWhiteColor,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: kPrimaryColor, width: 2)),
                  padding: EdgeInsets.symmetric(
                      vertical: getHeight(10), horizontal: getWidth(16)),
                  child: Text(
                    'Team A',
                    style: AppStyles.blackTextStyle().copyWith(
                      color: controller.selectedTeamPlayers.value == 'Team A'
                          ? kWhiteColor
                          : kGreyColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              SizedBox(width: getWidth(6)),
              GestureDetector(
                onTap: () {
                  controller.selectedTeamPlayers.value = 'Team B';
                  controller.displayedPlayers.value = controller.teamBPlayers;
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: controller.selectedTeamPlayers.value == 'Team B'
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
                      color: controller.selectedTeamPlayers.value == 'Team B'
                          ? kWhiteColor
                          : kGreyColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Spacing
          SizedBox(height: getHeight(16)),

          Expanded(
            child: GridView.builder(
              padding:
                  EdgeInsets.symmetric(vertical: getHeight(24), horizontal: 0),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: getWidth(0),
                mainAxisSpacing: getHeight(16),
                mainAxisExtent: getHeight(105),
              ),
              itemCount: controller.displayedPlayers.length,
              itemBuilder: (context, index) {
                final player = controller.displayedPlayers[index];
                return InkWell(
                  onTap: () {},
                  child: Column(
                    children: [
                      player.playerImage == null
                          ? Image.asset(
                              kTeamImg,
                              height: getHeight(76),
                              width: getWidth(89),
                              fit: BoxFit.cover,
                            )
                          : Image.file(
                              File(player.playerImage!.path),
                              height: getHeight(76),
                              width: getWidth(89),
                              fit: BoxFit.cover,
                            ),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(top: getHeight(3)),
                        decoration: const BoxDecoration(
                          border:
                              Border(top: BorderSide(color: kGreyShade1Color)),
                        ),
                        child: Text(
                          player.playerName,
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
