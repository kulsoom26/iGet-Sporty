import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/player_detail_dialog.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class AllPlayersScreen extends StatelessWidget {
  final VenueModel venue = Get.arguments;

  AllPlayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Players(${venue.otherPlayers!.length + 1})'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
          child: Column(
            children: [
              SizedBox(height: getHeight(25)),
              _buildPlayerInfo(context, venue.owner!, true),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: venue.otherPlayers?.length ?? 0,
                itemBuilder: (context, index) {
                  final player = venue.otherPlayers![index];
                  return _buildPlayerInfo(context, player, false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerInfo(
      BuildContext context, OwnerModel player, bool isOwner) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: EdgeInsets.only(bottom: getHeight(16)),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Image.asset(
                player.imageUrl!,
                height: getHeight(62),
                width: getWidth(62),
              ),
              SizedBox(width: getWidth(10)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        player.name,
                        style: AppStyles.blackTextStyle()
                            .copyWith(fontSize: 15.sp),
                      ),
                      isOwner
                          ? Text(
                              ' - Host',
                              style: AppStyles.greyTextStyle()
                                  .copyWith(fontSize: 14.sp),
                            )
                          : const SizedBox.shrink()
                    ],
                  ),
                  SizedBox(height: getHeight(6)),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: getWidth(20), vertical: getHeight(6)),
                    decoration: BoxDecoration(
                      color: kRedColor,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Text(
                      player.skillLevel,
                      style: AppStyles.whiteTextStyle().copyWith(
                        fontSize: 13.sp,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return PlayerDetailDialog(
                        owner: venue.owner!,
                        isFromPlay: true,
                      );
                    },
                  );
                },
                child: Image.asset(
                  kViewIcon,
                  height: getHeight(17),
                  width: getWidth(17),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
