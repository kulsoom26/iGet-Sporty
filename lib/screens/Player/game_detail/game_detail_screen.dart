import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/player_detail_dialog.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:intl/intl.dart';

class GameDetailScreen extends StatelessWidget {
  final VenueModel venue = Get.arguments;

  GameDetailScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: venue.sportsCategories.first.name),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVenueImage(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
              child: Column(
                children: [
                  SizedBox(height: getHeight(11)),
                  _buildVenueInfo(),
                  SizedBox(height: getHeight(35)),
                  _buildOwnerInfo(context),
                  SizedBox(height: getHeight(180)),
                  _buildJoinButton(),
                  SizedBox(height: getHeight(30)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVenueImage() {
    return Image.asset(
      venue.venueImage[0],
      width: double.infinity,
      height: getHeight(196),
      fit: BoxFit.cover,
    );
  }

  Widget _buildVenueInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.location_on, color: kGreyColor, size: 18.sp),
            SizedBox(width: getWidth(5)),
            Expanded(
              child: Text(
                venue.venueLocation,
                style: AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
              ),
            ),
          ],
        ),
        SizedBox(height: getHeight(10)),
        Row(
          children: [
            Icon(Icons.calendar_today, color: kGreyColor, size: 16.sp),
            SizedBox(width: getWidth(5)),
            Text(
              DateFormat('dd MMM yyyy / h:mm a').format(venue.dateTime),
              style: AppStyles.greyTextStyle().copyWith(fontSize: 16.sp),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOwnerInfo(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                venue.owner!.imageUrl!,
                height: getHeight(62),
                width: getWidth(62),
              ),
              Text(
                venue.ownerName,
                style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
              ),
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
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: getWidth(20), vertical: getHeight(6)),
                decoration: BoxDecoration(
                  color: kRedColor,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  venue.owner!.skillLevel,
                  style: AppStyles.whiteTextStyle().copyWith(
                    fontSize: 13.sp,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: kGreyShade1Color),
                ),
                child: Text(
                  venue.availableSpots,
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 15.sp),
                ),
              ),
            ],
          ),
          SizedBox(height: getHeight(12)),
          CustomButton(
            height: 32,
            width: 280,
            borderRadius: 8,
            textSize: 13,
            title: 'View Other Players',
            onTap: () {
              Get.toNamed(kAllPlayersScreenRoute, arguments: venue);
            },
          )
        ],
      ),
    );
  }

  Widget _buildJoinButton() {
    return CustomButton(
      height: 56,
      width: 330,
      title: 'Join Game',
      onTap: () {},
    );
  }
}
