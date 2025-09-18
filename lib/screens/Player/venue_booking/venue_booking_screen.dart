import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/user_model.dart' show UserModel;
import 'package:sporty_app/screens/Player/booking_history/controller/booking_history_controller.dart';
import 'package:sporty_app/screens/Player/favorites/controller/favorite_controller.dart'
    show FavoriteController;
import 'package:sporty_app/screens/Player/venue/controller/venue_controller.dart';
import 'package:sporty_app/screens/Player/venue_booking/controller/venue_booking_controller.dart';
import 'package:sporty_app/services/profile_services.dart';
import 'package:sporty_app/services/shared_prefererences.dart'
    show PreferencesService;
import 'package:sporty_app/services/venue_services.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class VenueBookingScreen extends StatefulWidget {
  VenueBookingScreen({super.key});

  @override
  State<VenueBookingScreen> createState() => _VenueBookingScreenState();
}

class _VenueBookingScreenState extends State<VenueBookingScreen> {
  final VenueBookingController controller = Get.find();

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
        log(controller.venue.id);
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
        _userData?.savedVenues?.contains(controller.venue.id) ?? false;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildVenueImage(isFavorite),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: getHeight(20)),
                  _buildVenueInfo(),
                  SizedBox(height: getHeight(21)),
                  _buildRatingAndReview(),
                  SizedBox(height: getHeight(20)),
                  _buildAvailableSports(),
                  SizedBox(height: getHeight(20)),
                  _buildDateAndTimeSelection(context),
                  SizedBox(height: getHeight(20)),
                  _buildAvailabilityButton(),
                  SizedBox(height: getHeight(20)),
                  Center(
                    child: Text(
                        'By clicking this button\nyou will be redirected to message screen!',
                        textAlign: TextAlign.center,
                        style: AppStyles.greyTextStyle()),
                  ),
                  SizedBox(height: getHeight(20)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVenueImage(bool isFavorite) {
    return Stack(
      children: [
        Image.network(
          controller.venue.images[0],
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
        Positioned(
          top: getHeight(27),
          left: getWidth(6),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              height: getHeight(32),
              width: getWidth(32),
              decoration: const BoxDecoration(
                  color: kWhiteColor, shape: BoxShape.circle),
              child: Center(
                child: Image.asset(
                  kBackIcon,
                  height: getHeight(20),
                  width: getWidth(20),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: getHeight(27),
          right: getWidth(12),
          child: GestureDetector(
            onTap: () async {
              try {
                VenuesController cont = Get.put(VenuesController());
                FavoriteController cont1 = Get.put(FavoriteController());
                BookingHistoryController cont2 =
                    Get.put(BookingHistoryController());
                final response =
                    await VenueServices.toggleSavedVenue(controller.venue.id);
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
                    if (mounted) {
                      setState(() {
                        _userData = updatedUserModel;
                      });
                    }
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
                  }
                  showCustomSnackbar("Success", response['message'],
                      backgroundColor: Colors.green);
                } else {
                  showCustomSnackbar("Error",
                      response['message'] ?? 'Failed to toggle saved venue');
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
                  _userData?.savedVenues?.contains(controller.venue.id) ?? false
                      ? kHeartFilledIcon
                      : kHeartIcon,
                  height: getHeight(20),
                  width: getWidth(20),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVenueInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          controller.venue.name,
          style: AppStyles.blackTextStyle().copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: getHeight(10)),
        Row(
          children: [
            Icon(Icons.location_on, color: kGreyColor, size: 18.sp),
            SizedBox(width: getWidth(4)),
            Text(controller.venue.location, style: AppStyles.greyTextStyle()),
          ],
        ),
        SizedBox(height: getHeight(10)),
        Row(
          children: [
            Icon(Icons.access_time, color: kGreyColor, size: 18.sp),
            SizedBox(width: getWidth(4)),
            Text('8:00 AM - 8:00 PM', style: AppStyles.greyTextStyle()),
          ],
        ),
        SizedBox(height: getHeight(10)),
        Row(
          children: [
            Icon(Icons.star, color: kPrimaryColor, size: 18.sp),
            SizedBox(width: getWidth(4)),
            Text(
              "${controller.venue.rating}",
              style: AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w600, fontSize: 14.sp),
            ),
            SizedBox(width: getWidth(24)),
            Row(
              children: [
                Image.asset(
                  kCoinIcon,
                  height: getHeight(13),
                  width: getWidth(16),
                ),
                SizedBox(width: getWidth(4)),
                Text(
                  "Rs. ${controller.venue.pricePerHour} / per hour",
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600, fontSize: 14.sp),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRatingAndReview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Ratings and reviews',
              style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
            ),
            GestureDetector(
              onTap: () {
                // Get.toNamed(kRatingsAndReviewsScreenRoute,
                //     arguments: controller.venue.customerReviews);
              },
              child: Text(
                'See All',
                style: AppStyles.blackTextStyle(),
              ),
            ),
          ],
        ),
        SizedBox(height: getHeight(20)),
        // controller.venue.reviews.isEmpty
        //     ? const Text('No reviews available')
        //     : _buildReviewCard(controller.venue.reviews.first)
      ],
    );
  }

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.asset(
                  review.userImage,
                  height: getHeight(45),
                  width: getWidth(45),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: getWidth(16)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.userName,
                    style: AppStyles.greyTextStyle()
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: getWidth(2)),
                  Text(
                    controller.formatTimeAgo(review.dateTime),
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(Icons.star,
                      color: index < review.rating ? kPrimaryColor : kGreyColor,
                      size: 18.sp),
                ),
              ),
            ],
          ),
          SizedBox(height: getHeight(14)),
          Text(
            review.reviewDetail,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.greyTextStyle(),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableSports() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Available Sports',
          style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
        ),
        SizedBox(height: getHeight(16)),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: controller.venue.sports.map((sportName) {
            final sportModel = sportsList.firstWhere(
              (s) => s.name == sportName,
              orElse: () => SportsModel(name: sportName, icon: ''),
            );

            if (sportModel.icon.isEmpty) {
              return SizedBox();
            }

            return GestureDetector(
              onTap: () {
                controller.toggleSportSelection(sportModel);
              },
              child: Padding(
                padding: EdgeInsets.only(right: getWidth(15)),
                child: Obx(() {
                  final isSelected =
                      controller.selectedSports.contains(sportModel);

                  return Container(
                    width: getWidth(40),
                    height: getHeight(40),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.white,
                      border: Border.all(
                        color: isSelected ? kSecondaryColor : kGreyShade1Color,
                      ),
                    ),
                    child: Center(
                      child: Image.asset(
                        sportModel.icon,
                        height: getHeight(20),
                        width: getWidth(20),
                        color: isSelected ? kSecondaryColor : kGreyColor,
                      ),
                    ),
                  );
                }),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateAndTimeSelection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose Date',
          style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
        ),
        SizedBox(height: getHeight(12)),
        GestureDetector(
            onTap: () => controller.chooseDate(context),
            child: Obx(
              () => _buildSelectField(
                  hintText: controller.selectedDate.value.isEmpty
                      ? "Select date"
                      : controller.selectedDate.value,
                  icon: kCalendarIcon),
            )),
        SizedBox(height: getHeight(20)),
        Text(
          'Choose Time Slot',
          style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
        ),
        SizedBox(height: getHeight(12)),
        GestureDetector(
      onTap: () async {
        final fromPicked = await showTimePicker(
          context: context,
          helpText: "Select Start Time",
          initialTime: TimeOfDay.now(),
        );

        if (fromPicked != null) {
          controller.fromTime.value = fromPicked.format(context);
          final toPicked = await showTimePicker(
            context: context,
            helpText: "Select End Time",
            initialTime: TimeOfDay.now(),
          );

          if (toPicked != null) {
            controller.toTime.value = toPicked.format(context);

            controller.selectedTimeSlot.value =
                "${controller.fromTime.value} - ${controller.toTime.value}";
          }
        }
      },
      child: Obx(
        () => _buildSelectField(
          hintText: controller.selectedTimeSlot.value.isEmpty
              ? "Select Time Slot"
              : controller.selectedTimeSlot.value,
          icon: kSlotIcon,
        ),
      ),
    ),
        // GestureDetector(
        //     onTap: () => _chooseTimeSlot(context),
        //     child: Obx(
        //       () => _buildSelectField(
        //           hintText: controller.selectedTimeSlot.value.isEmpty
        //               ? "Select time slot"
        //               : controller.selectedTimeSlot.value,
        //           icon: kSlotIcon),
        //     )),
      ],
    );
  }

  Widget _buildSelectField({required String hintText, required String icon}) {
    return Container(
      height: getHeight(54),
      padding: EdgeInsets.symmetric(horizontal: getWidth(15)),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hintText,
            style: AppStyles.greyTextStyle(),
          ),
          Image.asset(
            icon,
            height: getHeight(24),
            width: getWidth(24),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityButton() {
    return Center(
      child: CustomButton(
        height: 56,
        width: 330,
        title: 'See Availability',
        onTap: () {
          controller.submit();
        },
      ),
    );
  }

  Future<void> _chooseTimeSlot(BuildContext context) async {
    final List<String> availableSlots = [
      "09:00 AM",
      "10:00 AM",
      "11:00 AM",
      "11:30 AM",
      "03:00 PM",
      "05:00 PM"
    ];

    final List<String> allSlots = [
      "09:00 AM",
      "09:30 AM",
      "10:00 AM",
      "10:30 AM",
      "11:00 AM",
      "11:30 AM",
      "03:00 PM",
      "03:30 PM",
      "04:00 PM",
      "04:30 PM",
      "05:00 PM",
      "05:30 PM"
    ];

    await showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: EdgeInsets.zero,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(24), vertical: getHeight(10)),
            height: getHeight(275),
            width: getWidth(375),
            decoration: BoxDecoration(
                color: kWhiteColor, borderRadius: BorderRadius.circular(10)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: getWidth(6),
                      mainAxisSpacing: getHeight(12),
                      mainAxisExtent: getHeight(41)),
                  itemCount: allSlots.length,
                  itemBuilder: (context, index) {
                    String slot = allSlots[index];
                    bool isAvailable = availableSlots.contains(slot);
                    bool isSelected = slot == controller.selectedTimeSlot.value;

                    return GestureDetector(
                      onTap: isAvailable
                          ? () => controller.selectTimeSlot(slot)
                          : null,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected ? kSecondaryColor : kWhiteColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? kSecondaryColor
                                : isAvailable
                                    ? kBlackShade1Color
                                    : kRedColor,
                          ),
                        ),
                        child: Text(
                          slot,
                          style: GoogleFonts.manrope(
                            color: isSelected
                                ? kWhiteColor
                                : isAvailable
                                    ? kGreyColor
                                    : kRedColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: getHeight(30)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration:
                              const BoxDecoration(color: kBlackShade1Color),
                        ),
                        SizedBox(width: getWidth(6)),
                        Text('Available',
                            style: GoogleFonts.manrope(
                                color: kGreyColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15.sp)),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: kRedColor,
                          ),
                        ),
                        SizedBox(width: getWidth(6)),
                        Text('Already Booked',
                            style: GoogleFonts.manrope(
                                color: kGreyColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 15.sp)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
