import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/rating_dialog.dart';
import 'package:sporty_app/models/group_model.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class PlayerDetailDialog extends StatelessWidget {
  final int index;
  final OwnerModel owner;
  final bool isFromPlay;

  const PlayerDetailDialog(
      {super.key, required this.owner, this.index = 0, this.isFromPlay = false});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: kWhiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: getWidth(193),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Container(
                      height: getHeight(120),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: isFromPlay ? kSecondaryColor : kPrimaryColor,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12))),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        height: getHeight(25),
                        width: getWidth(38),
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(3),
                            bottomRight: Radius.circular(12),
                          ),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFF32B488),
                              Color(0xFF08724E),
                            ],
                            begin: Alignment.centerLeft,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '02',
                            style: AppStyles.whiteTextStyle()
                                .copyWith(fontSize: 14.sp),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: getWidth(7),
                      bottom: getHeight(8),
                      child: _buildSkillLevelBadge(owner.skillLevel),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: getHeight(11)),
                      _buildAvailableBadge(),
                      SizedBox(height: getHeight(8)),
                      _buildRatingSection(),
                      SizedBox(height: getHeight(10)),
                      _buildPlaysSection(),
                      SizedBox(height: getHeight(9)),
                      _buildActionButtons(context),
                      SizedBox(height: getHeight(7)),
                    ],
                  ),
                ),
              ],
            ),
            _buildPlayerImage(),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerImage() {
    return Positioned(
      right: 0,
      child: SizedBox(
        height: getHeight(146),
        child: Image.asset(
          kPlayer,
          height: getHeight(146),
          width: getWidth(125),
        ),
      ),
    );
  }

  Widget _buildSkillLevelBadge(String skillLevel) {
    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: getWidth(9), vertical: getHeight(5)),
      decoration: BoxDecoration(
        color: kBlackShade2Color.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        skillLevel,
        style: AppStyles.whiteTextStyle().copyWith(fontSize: 13.sp),
      ),
    );
  }

  Widget _buildAvailableBadge() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          owner.name,
          style: AppStyles.blackTextStyle()
              .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w700),
        ),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(3), vertical: getHeight(5.5)),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: kPrimaryColor,
              )),
          child: Text(
            'Available',
            style: AppStyles.blackTextStyle().copyWith(fontSize: 13.sp),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingSection() {
    return InkWell(
      onTap: () {
        if (!isFromPlay) {
          Get.toNamed(kRatingsAndReviewsScreenRoute,
              arguments: owner.customerReviews);
        }
      },
      child: Row(
        children: [
          Text('Rating:',
              style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
          SizedBox(width: getWidth(12)),
          Row(
            children: [
              Icon(Icons.star, color: kYellowColor, size: getHeight(24)),
              SizedBox(width: getWidth(8)),
              Text(owner.rating.toString(),
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontSize: 14.sp, fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlaysSection() {
    return Row(
      children: [
        Text('Plays:',
            style: AppStyles.greyTextStyle().copyWith(fontSize: 14.sp)),
        SizedBox(width: getWidth(12)),
        Row(
          children: owner.sports.map((sport) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(4)),
              child: Image.asset(
                sport.icon,
                height: getHeight(20),
                width: getWidth(20),
                fit: BoxFit.contain,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        CustomButton(
          height: 32,
          borderRadius: 8,
          color: isFromPlay ? kSecondaryColor : kPrimaryColor,
          title: 'View Stats',
          onTap: () {
            showPlayerStatsDialog(
              context,
              owner.matchesPlayed,
              owner.wonMatches,
              owner.lostMatches,
            );
          },
          textSize: 13,
          width: double.infinity,
        ),
        isFromPlay ? const SizedBox.shrink() : SizedBox(height: getHeight(7)),
        isFromPlay
            ? const SizedBox.shrink()
            : CustomButton(
                height: 32,
                borderRadius: 8,
                title: 'Rate Player',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return ReviewDialog(
                        index: index,
                      );
                    },
                  );
                },
                textSize: 13,
                width: double.infinity,
              ),
      ],
    );
  }

  void showPlayerStatsDialog(
      BuildContext context, int matchesPlayed, int won, int lost) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return PlayerStatsDialog(
          matchesPlayed: matchesPlayed,
          wonMatches: won,
          lostMatches: lost,
        );
      },
    );
  }
}

class PlayerStatsDialog extends StatelessWidget {
  final int matchesPlayed;
  final int wonMatches;
  final int lostMatches;

  const PlayerStatsDialog({super.key, 
    required this.matchesPlayed,
    required this.wonMatches,
    required this.lostMatches,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: kWhiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: getWidth(193),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: getHeight(60)),
                  _buildStatRow('Matches Played', matchesPlayed, kRedColor),
                  SizedBox(height: getHeight(12)),
                  _buildStatRow('Won', wonMatches, kPrimaryColor),
                  SizedBox(height: getHeight(12)),
                  _buildStatRow('Lost', lostMatches, kSecondaryColor),
                  SizedBox(height: getHeight(40)),
                  CustomButton(
                    height: 32,
                    borderRadius: 8,
                    color: kSecondaryColor,
                    title: 'Back',
                    textSize: 13,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    width: double.infinity,
                  ),
                  SizedBox(height: getHeight(10)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: getHeight(25),
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(3),
          bottomRight: Radius.circular(12),
        ),
        gradient: LinearGradient(
          colors: [
            Color(0xFF32B488),
            Color(0xFF08724E),
          ],
          begin: Alignment.centerLeft,
        ),
      ),
      child: Center(
        child: Text(
          "Player Stat's",
          style: AppStyles.whiteTextStyle().copyWith(fontSize: 14.sp),
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, int value, Color barColor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
            ),
            Text(
              value.toString().padLeft(2, '0'),
              style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
            ),
          ],
        ),
        SizedBox(height: getHeight(8)),
        SizedBox(
          width: double.infinity,
          child: _buildProgressBar(value, barColor),
        ),
      ],
    );
  }

  Widget _buildProgressBar(int value, Color color) {
    double progressValue = value / matchesPlayed.clamp(1, 100).toDouble();
    return ClipRRect(
      borderRadius: BorderRadius.circular(getHeight(8)),
      child: LinearProgressIndicator(
        value: progressValue,
        backgroundColor: kGreyColor.withOpacity(0.3),
        valueColor: AlwaysStoppedAnimation<Color>(color),
        minHeight: getHeight(8),
      ),
    );
  }
}
