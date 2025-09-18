import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/Player/enable_location/controller/enable_location_controller.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class EnableLocationScreen extends StatelessWidget {
  final EnableLocationController locationController = Get.find();
  final PlayerHomeController homeController = Get.find();

  EnableLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(15)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(kLocationIcon,
                  height: getHeight(110), width: getWidth(110)),
              SizedBox(height: getHeight(40)),
              Text(
                "Enable your location",
                style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: getHeight(8)),
              Text(
                "Choose your location to find the best sports\nvenues and events near you",
                textAlign: TextAlign.center,
                style: AppStyles.greyTextStyle().copyWith(
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: getHeight(40)),
              Obx(
                () => locationController.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: kPrimaryColor,
                        ),
                      )
                    : CustomButton(
                        height: 54,
                        width: 293,
                        title: "Use my location",
                        onTap: () {
                          locationController.getLocation();
                        },
                      ),
              ),
              SizedBox(height: getHeight(35)),
              GestureDetector(
                onTap: () {
                  homeController.updateLocation("No location detected");
                },
                child: Text(
                  "Skip for now",
                  style: AppStyles.greyTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
