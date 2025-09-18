import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/screens/venue_owner/venues/controller/all_venues_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:get/get.dart';

class OwnerVenueCard extends StatelessWidget {
  final Venue venue;
  final double width;
  final Function()? onTap;
  final int index;
  final AllVenuesController controller = Get.find();

  OwnerVenueCard(
      {super.key,
      required this.venue,
      this.width = 257,
      this.onTap,
      required this.index});

  double _calculateAverageRating(List<ReviewModel> reviews) {
    if (reviews.isEmpty) return 0.0;
    double totalRating =
        reviews.fold(0.0, (sum, review) => sum + review.rating);
    return totalRating / reviews.length;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: getWidth(width),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: kWhiteColor,
            border: Border.all(color: kGreyShade1Color)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(7),
                      topRight: Radius.circular(7)),
                  child: Image.network(
                    venue.venueImage![0],
                    height: getHeight(182),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: getHeight(12),
                  right: getWidth(12),
                  child: Column(
                    children: [
                      GestureDetector(
                          onTap: () {
                            Get.toNamed(kEditVenueScreenRoute,
                                arguments: {'venue': venue});
                          },
                          child: Container(
                            height: getHeight(32),
                            width: getWidth(32),
                            decoration: const BoxDecoration(
                                color: kWhiteColor, shape: BoxShape.circle),
                            child: Center(
                              child: Image.asset(
                                kEditIcon,
                                height: getHeight(18),
                                width: getWidth(18),
                                color: kRedColor,
                              ),
                            ),
                          )),
                      SizedBox(height: getHeight(12)),
                      GestureDetector(
                          onTap: () {
                            controller.deleteVenue(venue.id!);
                          },
                          child: Container(
                            height: getHeight(32),
                            width: getWidth(32),
                            decoration: const BoxDecoration(
                                color: kRedColor, shape: BoxShape.circle),
                            child: Center(
                              child: Obx(() => controller.isDeleting.value &&
                                      controller.venueId.value == venue.id
                                  ? const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Center(
                                        child: CircularProgressIndicator(
                                          color: kWhiteColor,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    )
                                  : Icon(
                                      Icons.delete,
                                      color: kWhiteColor,
                                      size: 18.sp,
                                    )),
                            ),
                          )),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        venue.venueName!,
                        style: AppStyles.blackTextStyle(),
                      ),
                      Row(
                        children: [
                          Icon(Icons.star, color: kPrimaryColor, size: 18.sp),
                          SizedBox(width: getWidth(2)),
                          Text(
                            " ${_calculateAverageRating(venue.customerReviews ?? []).toStringAsFixed(1)}",
                            style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    venue.venueLocation!,
                    maxLines: 1,
                    style: AppStyles.greyTextStyle().copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        overflow: TextOverflow.ellipsis),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ...venue.sportsCategories!.map((sportName) {
                        final icon = _getIconForSport(sportName);
                        return Padding(
                          padding: EdgeInsets.only(right: getWidth(10)),
                          child: icon != null
                              ? Image.asset(
                                  icon,
                                  height: getHeight(14),
                                  width: getWidth(14),
                                  color: kGreyColor,
                                )
                              : const SizedBox.shrink(),
                        );
                      }),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Rs. ${venue.pricePerHour}",
                            style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            "per hour",
                            style: AppStyles.greyTextStyle().copyWith(
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _getIconForSport(String sportName) {
    final sport = sportsList.firstWhere((sport) => sport.name == sportName,
        orElse: () => SportsModel(name: '', icon: ''));
    return sport.icon.isNotEmpty ? sport.icon : null;
  }
}
