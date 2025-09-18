import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

Widget buildTopRow({
  final bool isOwner = false,
}) {
  final PlayerHomeController controller = Get.find();
  return Container(
    height: getHeight(100),
    color: kPrimaryColor,
    padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
    child: Column(
      children: [
        SizedBox(height: getHeight(55)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Get.toNamed(kChangeLocationScreenRoute);
              },
              child: Obx(() => Row(
                    children: [
                      Image.asset(kLocationIc,
                          height: getHeight(18), width: getWidth(14)),
                      SizedBox(width: getWidth(11)),
                      Text(
                        controller.location.value,
                        style: AppStyles.whiteTextStyle().copyWith(
                            fontSize: 14.sp, fontWeight: FontWeight.w400),
                      ),
                      SizedBox(width: getWidth(11)),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: kWhiteColor,
                      ),
                    ],
                  )),
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (isOwner) {
                      Get.toNamed(kVenueOwnerNotificationsScreenRoute);
                    } else {
                      Get.toNamed(kPlayerNotificationsScreenRoute);
                    }
                  },
                  child: Image.asset(knotifcationIcon,
                      height: getHeight(20), width: getWidth(20)),
                ),
                SizedBox(width: getWidth(14)),
                GestureDetector(
                  onTap: () {
                    if (isOwner) {
                      Get.toNamed(kVenueOwnerProfileScreenRoute,
                          arguments: true);
                    } else {
                      Get.toNamed(kPlayerProfileScreenRoute, arguments: true);
                    }
                  },
                  child: Image.asset(kAvatar,
                      height: getHeight(22), width: getWidth(16)),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}
