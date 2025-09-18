import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/venue_owner/venue_owner_home/controller/venue_owner_home_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class VenueOwnerHomeScreen extends StatefulWidget {
  const VenueOwnerHomeScreen({super.key});

  @override
  State<VenueOwnerHomeScreen> createState() => _VenueOwnerHomeScreenState();
}

class _VenueOwnerHomeScreenState extends State<VenueOwnerHomeScreen> {
  final VenueOwnerHomeController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getAllRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildtopWidget(),
            SizedBox(height: getHeight(25)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
              child: Text(
                "Upcoming Requests",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
              ),
            ),
            _buildUpcomingRequests(),
          ],
        ),
      ),
    );
  }

  Widget _buildtopWidget() {
    return Stack(
      children: [
        Container(
          height: getHeight(267),
          color: Colors.transparent,
        ),
        Positioned(
          top: getHeight(0),
          left: getWidth(0),
          right: getWidth(0),
          child: Container(
            height: getHeight(207),
            decoration: const BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40)),
            ),
          ),
        ),
        Positioned(
          top: getHeight(55),
          left: getWidth(16),
          right: getWidth(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                kMenuIcon,
                height: getHeight(20),
                width: getWidth(20),
                color: kWhiteColor,
              ),
              Text(
                "Dashboard",
                style: AppStyles.whiteTextStyle().copyWith(fontSize: 18.sp),
              ),
              GestureDetector(
                onTap: () {
                  Get.toNamed(kVenueOwnerNotificationsScreenRoute);
                },
                child: Image.asset(
                  knotifcationIcon,
                  height: getHeight(20),
                  width: getWidth(20),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: getHeight(0),
          left: getWidth(16),
          right: getWidth(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: kGreyShade1Color),
            ),
            child: Column(
              children: [
                SizedBox(height: getHeight(18)),
                Text(
                  "Today",
                  style: AppStyles.whiteTextStyle().copyWith(fontSize: 18.sp),
                ),
                Text(
                  "\$244.00",
                  style: AppStyles.whiteTextStyle()
                      .copyWith(fontSize: 22.sp, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: getHeight(20)),
                const Divider(height: 0, color: kGreyShade7Color),
                SizedBox(height: getHeight(7)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            kRepeatIcon,
                            height: getHeight(18),
                            width: getWidth(18),
                          ),
                          SizedBox(width: getWidth(5)),
                          Text(
                            "4 Bookings",
                            style: AppStyles.blackTextStyle(),
                          ),
                        ],
                      ),
                      CustomButton(
                        title: "Withdrawal",
                        onTap: () {},
                        color: kBlackTextColor,
                        borderRadius: 12,
                        textColor: kPrimaryColor,
                        textSize: 15,
                        width: 107,
                        height: 37,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: getHeight(6)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingRequests() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
      child: Obx(() {
        return controller.isLoading.value
            ? SizedBox(
                height: getHeight(400),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  ),
                ),
              )
            : controller.upcomingBookings.isEmpty
                ? SizedBox(
                    height: getHeight(400),
                    child: const Center(
                      child: Text('No upcoming requests'),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: getHeight(15)),
                    shrinkWrap: true,
                    itemCount: controller.upcomingBookings.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final booking = controller.upcomingBookings[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: getHeight(12)),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: getHeight(16),
                              horizontal: getWidth(12)),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: kGreyShade1Color),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    booking.player.name!,
                                    style: AppStyles.blackTextStyle().copyWith(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child:
                                        booking.player.profilePicture == null ||
                                                booking.player.profilePicture!
                                                    .isEmpty
                                            ? Image.asset(
                                                kUserImg,
                                                height: getHeight(44),
                                                width: getWidth(44),
                                                fit: BoxFit.cover,
                                              )
                                            : Image.network(
                                                booking.player.profilePicture!,
                                                height: getHeight(44),
                                                width: getWidth(44),
                                                fit: BoxFit.cover,
                                              ),
                                  ),
                                ],
                              ),
                              SizedBox(height: getHeight(4)),
                              Text(
                                  DateFormat('dd - MMM - yyyy')
                                      .format(booking.date),
                                  style: AppStyles.blackTextStyle()
                                      .copyWith(fontSize: 14.sp)),
                              SizedBox(height: getHeight(4)),
                              Text("${booking.timeFrom} - ${booking.timeTo}",
                                  style: AppStyles.greyTextStyle()
                                      .copyWith(fontSize: 14.sp)),
                              SizedBox(height: getHeight(4)),
                              Text("Regular / Tournament",
                                  style: AppStyles.greyTextStyle()
                                      .copyWith(fontSize: 14.sp)),
                              SizedBox(height: getHeight(20)),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomButton(
                                    title: "Decline",
                                    onTap: () {
                                      // controller.declineBooking(booking);
                                    },
                                    color: Colors.transparent,
                                    borderColor: kPrimaryColor,
                                    textColor: kPrimaryColor,
                                    width: 150,
                                    borderRadius: 8,
                                    height: 54,
                                  ),
                                  CustomButton(
                                    title: "Chat",
                                    onTap: () {
                                      Get.toNamed(kChatScreenScreenRoute,
                                          arguments: {
                                            'booking': booking,
                                            'isOwner': true
                                          });
                                    },
                                    width: 130,
                                    borderRadius: 8,
                                    height: 54,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
      }),
    );
  }
}
