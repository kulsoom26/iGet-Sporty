import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/screens/Player/booking_history/controller/booking_history_controller.dart';
import 'package:sporty_app/screens/Player/favorites/controller/favorite_controller.dart';
import 'package:sporty_app/screens/Player/venue/controller/venue_controller.dart';
import 'package:sporty_app/services/profile_services.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/venue_services.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:get/get.dart';

class VenueCard extends StatefulWidget {
  final VenueModelPlayer venue;
  final double width;
  final Function()? onTap;

  VenueCard({super.key, required this.venue, this.width = 257, this.onTap});

  @override
  State<VenueCard> createState() => _VenueCardState();
}

class _VenueCardState extends State<VenueCard> {
  final PreferencesService prefs = PreferencesService();

  UserModel? _userData;

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  Future<void> getUserData() async {
    try {
      UserModel? user = await prefs.getUserModel();
      if (user != null && mounted) {
        setState(() {
          _userData = user;
        });
        log(widget.venue.id);
        log(_userData!.savedVenues.toString());
        log("User savedVenues length: ${_userData!.savedVenues?.length ?? 0}");
      }
    } catch (e) {
      log('Error fetching user data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isFavorite =
        _userData?.savedVenues?.contains(widget.venue.id) ?? false;
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        width: getWidth(widget.width),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: kWhiteColor,
          border: Border.all(color: kGreyShade1Color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(7),
                    topRight: Radius.circular(7),
                  ),
                  child: Image.network(
                    widget.venue.images[0],
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        kVenueImg1,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
                Positioned(
                  top: getHeight(12),
                  right: getWidth(12),
                  child: GestureDetector(
                    onTap: () async {
                      try {
                        VenuesController cont = Get.put(VenuesController());
                        FavoriteController cont1 = Get.put(FavoriteController());
                        BookingHistoryController cont2 = Get.put(BookingHistoryController());
                        final response = await VenueServices.toggleSavedVenue(
                            widget.venue.id);
                        if (response['success'] == true) {
                          final profileResponse =
                              await ProfileServices.viewPlayerProfile();
                          if (profileResponse['success'] == true) {
                            var user = profileResponse['data']['user'];
                            final updatedUserModel = UserModel.fromJson(user);
                            await prefs.saveUserModel(updatedUserModel);
                            prefs.setUserType(user['role']);
                            prefs.setUserLogin(true);
                            cont.updateUser(updatedUserModel);
                            cont.venues.clear();
                            cont.filteredVenues.clear();
                            cont.popularVenues.clear();
                            cont.selectedSport.value = 0;
                            await cont.getAllVenues();
                            cont.filterVenues();
                            cont1.favoriteVenues.clear();
                            await cont1.fetchFavoriteVenues();
                            cont2.bookedVenues.clear();
                            await cont2.fetchBookingHistory();

                            
                            if (mounted) {
                              setState(() {});
                            }
                          }
                          showCustomSnackbar("Success", response['message'],
                              backgroundColor: Colors.green);
                        } else {
                          showCustomSnackbar(
                              "Error",
                              response['message'] ??
                                  'Failed to toggle saved venue');
                        }
                      } catch (e) {
                        log('Error toggling saved venue: $e');
                        showCustomSnackbar("Error", 'Something went wrong');
                      }
                    },
                    child: Container(
                      height: getHeight(32),
                      width: getWidth(32),
                      decoration: const BoxDecoration(
                        color: kWhiteColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Image.asset(
                          isFavorite ? kHeartFilledIcon : kHeartIcon,
                          height: getHeight(20),
                          width: getWidth(20),
                        ),
                      ),
                    ),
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
                        widget.venue.name,
                        style: AppStyles.blackTextStyle(),
                      ),
                      Row(
                        children: [
                          Icon(Icons.star, color: kPrimaryColor, size: 18.sp),
                          SizedBox(width: getWidth(2)),
                          Text(
                            "${widget.venue.rating}",
                            style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    widget.venue.location,
                    style: AppStyles.greyTextStyle().copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      ...List.generate(widget.venue.sports.length, (int index) {
                        final sportName = widget.venue.sports[index];
                        final sportModel = sportsList.firstWhere(
                          (sport) =>
                              sport.name.toLowerCase() ==
                              sportName.toLowerCase(),
                          orElse: () => SportsModel(name: sportName, icon: ''),
                        );
                        return Padding(
                          padding: EdgeInsets.only(right: getWidth(10)),
                          child: Image.asset(
                            sportModel.icon,
                            height: getHeight(14),
                            width: getWidth(14),
                            color: kGreyColor,
                          ),
                        );
                      }),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Rs. ${widget.venue.pricePerHour}",
                            style: AppStyles.blackTextStyle().copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          Text(
                            "per person",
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
}
