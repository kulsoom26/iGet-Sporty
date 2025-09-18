import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/screens/venue_owner/venue_owner_notifications/controller/venue_owner_notifcation_controller.dart';
import 'package:sporty_app/utils/app_styles.dart';

class VenueOwnerNotificationScreen extends StatelessWidget {
  final VenueOwnerNotifcationController controller = Get.find();

  VenueOwnerNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Notifications'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
        child: Obx(
          () => ListView.builder(
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final notification = controller.notifications[index];
              final isToday = controller.isToday(notification.time);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (index == 0 ||
                      !controller
                          .isToday(controller.notifications[index - 1].time))
                    Padding(
                      padding: EdgeInsets.only(
                          top: getHeight(20), bottom: getHeight(10)),
                      child: Text(
                        isToday
                            ? 'Today'
                            : DateFormat('d MMM y').format(notification.time),
                        style: AppStyles.blackTextStyle(),
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: getHeight(20)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notification.title,
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: getHeight(2)),
                        Text(
                          notification.content,
                          style: AppStyles.greyTextStyle().copyWith(
                              fontSize: 14.sp, fontWeight: FontWeight.w400),
                        ),
                        SizedBox(height: getHeight(2)),
                        Text(
                          controller.formatTimeAgo(notification.time),
                          style: AppStyles.greyTextStyle().copyWith(
                              fontSize: 14.sp, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
