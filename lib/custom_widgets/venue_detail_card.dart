import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/player_detail_dialog.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/Player/play/controller/play_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class VenueDetailCard extends StatelessWidget {
  final VenueModel venue;
  final bool isFromPlay;
  final String? tabValue;
  const VenueDetailCard({
    super.key,
    required this.venue,
    this.isFromPlay = false,
    this.tabValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: getWidth(339),
      padding: EdgeInsets.symmetric(
        horizontal: getWidth(12),
        vertical: getHeight(12),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  venue.venueImage[0],
                  height: getHeight(63),
                  width: getWidth(62),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: getWidth(11)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    venue.venueName,
                    style: AppStyles.blackTextStyle(),
                  ),
                  SizedBox(height: getHeight(4)),
                  Row(
                    children: [
                      Text(
                        "by ${venue.ownerName}",
                        style: AppStyles.greyTextStyle(),
                      ),
                      SizedBox(width: getWidth(4)),
                      isFromPlay && venue.gameStatus != 'Played'
                          ? GestureDetector(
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
                            )
                          : const SizedBox.shrink(),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              venue.gameStatus != 'Played'
                  ? Container(
                      width: getWidth(41),
                      height: getHeight(38),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        border: Border.all(color: kGreyShade1Color),
                      ),
                      child: Center(
                        child: Text(
                          venue.availableSpots,
                          style: AppStyles.blackTextStyle(),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
          SizedBox(height: getHeight(5)),
          Text(
            "${venue.venueDistance} km away",
            style: AppStyles.greyTextStyle()
                .copyWith(fontSize: 13.sp, color: kGreyShadeColor),
          ),
          SizedBox(height: getHeight(12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatDateTime(venue.dateTime),
                    style: AppStyles.blackTextStyle(),
                  ),
                  isFromPlay
                      ? SizedBox(height: getHeight(6))
                      : const SizedBox.shrink(),
                  isFromPlay
                      ? Row(
                          children: [
                            Image.asset(
                              venue.sportsCategories[0].icon,
                              height: getHeight(20),
                              width: getWidth(20),
                              color: kGreyColor,
                            ),
                            SizedBox(width: getWidth(8)),
                            Container(
                              height: getHeight(22),
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(11)),
                              decoration: BoxDecoration(
                                  color: kRedColor,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Center(
                                child: Text(
                                  venue.owner!.skillLevel,
                                  style: AppStyles.whiteTextStyle()
                                      .copyWith(fontSize: 13.sp),
                                ),
                              ),
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                  SizedBox(height: getHeight(2)),
                  Row(
                    children: [
                      Image.asset(
                        kLocationIc,
                        height: getHeight(15),
                        width: getWidth(15),
                        color: kGreyColor,
                      ),
                      SizedBox(width: getWidth(4)),
                      Text(
                        venue.venueLocation,
                        style: AppStyles.greyTextStyle(),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Rs. ${venue.pricePerPerson}",
                    style: AppStyles.blackTextStyle(),
                  ),
                  SizedBox(height: getHeight(2)),
                  Text(
                    "Per Person",
                    style: AppStyles.greyTextStyle(),
                  ),
                ],
              ),
            ],
          ),
          isFromPlay
              ? SizedBox(height: getHeight(14))
              : const SizedBox.shrink(),
          isFromPlay
              ? Center(
                  child: CustomButton(
                    height: 32,
                    width: 280,
                    borderRadius: 8,
                    textSize: 13,
                    title: tabValue == 'Other Sports'
                        ? 'Join Game'
                        : tabValue == 'My Sports'
                            ? 'Request sended'
                            : venue.gameStatus == 'Upcoming'
                                ? 'Cancel Game'
                                : venue.gameStatus == 'Played'
                                    ? 'View Score'
                                    : venue.gameStatus == 'Ongoing'
                                        ? 'Scoring'
                                        : 'Join Game',
                    onTap: () {
                      if (tabValue == 'Other Sports') {
                        Get.find<PlayController>().joinGame(venue);
                      } else if (venue.gameStatus == 'Ongoing') {
                        if (venue.sportsCategories[0].name == 'Cricket') {
                          Get.toNamed(kSelectCricketDetailsScreenRoute);
                        }
                        if (venue.sportsCategories[0].name == 'Football') {
                          Get.toNamed(kSelectFootballDetailsScreenRoute);
                        }
                      }
                    },
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }

  String formatDateTime(DateTime dateTime) {
    final DateFormat dateFormatter = DateFormat('d MMM y');
    final DateFormat timeFormatter = DateFormat('h:mm a');
    return '${dateFormatter.format(dateTime)} / ${timeFormatter.format(dateTime)}';
  }
}
