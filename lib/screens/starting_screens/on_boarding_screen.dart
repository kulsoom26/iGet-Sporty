import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/starting_screens/controller/on_boarding_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class OnboardingScreen extends StatelessWidget {
  final OnboardingController onboardingController = Get.find();

  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            left: getWidth(-16),
            top: getHeight(48),
            child: Image.asset(
              kLogo,
              height: getHeight(40),
              width: getWidth(140),
            ),
          ),
          Obx(() => onboardingController.currentPage.value != 2
              ? const SizedBox.shrink()
              : Positioned(
                  left: 0,
                  top: 0,
                  child: Image.asset(
                    kLines1,
                    height: getHeight(250),
                    width: getWidth(300),
                    fit: BoxFit.cover,
                  ),
                )),
          Obx(() => onboardingController.currentPage.value == 2
              ? const SizedBox.shrink()
              : Positioned(
                  right: 0,
                  child: Image.asset(
                    kLines,
                    height: getHeight(490),
                    width: getWidth(220),
                    fit: BoxFit.cover,
                  ),
                )),
          Center(
            child: Image.asset(
              kBgImage,
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          PageView(
            onPageChanged: (index) {
              onboardingController.setCurrentPage(index);
            },
            children: [
              const OnboardingPage1(),
              const OnboardingPage2(),
              OnboardingPage3(),
            ],
          ),
          Positioned(
            bottom: onboardingController.currentPage.value == 2
                ? getHeight(45)
                : getHeight(70),
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: getWidth(40)),
                  Obx(() {
                    return Row(
                      children: List.generate(3, (index) {
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: getWidth(3)),
                          width: onboardingController.currentPage.value == index
                              ? getWidth(25)
                              : getWidth(8),
                          height: getHeight(8),
                          decoration: BoxDecoration(
                            color:
                                onboardingController.currentPage.value == index
                                    ? kPrimaryColor
                                    : kPrimaryColor.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                        );
                      }),
                    );
                  }),
                  GestureDetector(
                    onTap: () {
                      Get.offAndToNamed(kLoginScreenRoute);
                    },
                    child: Text(
                      "Skip",
                      style: AppStyles.primaryTextStyle().copyWith(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: getHeight(90)),
        Image.asset(
          kOnBoarding1,
          height: getHeight(438),
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SizedBox(height: getHeight(40)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("JOIN REAL TIME MATCHES",
                  style: AppStyles.primaryTextStyle()
                      .copyWith(fontSize: 26.sp, fontWeight: FontWeight.w600)),
              Text("Create or join games in real time.",
                  style:
                      AppStyles.primaryTextStyle().copyWith(fontSize: 16.sp)),
            ],
          ),
        ),
      ],
    );
  }
}

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: getHeight(140)),
        Image.asset(
          kOnBoarding2,
          height: getHeight(400),
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SizedBox(height: getHeight(10)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("CONNECT WITH OTHER PLAYERS",
                  style: AppStyles.primaryTextStyle()
                      .copyWith(fontSize: 26.sp, fontWeight: FontWeight.w600)),
              Text("Connect with players for upcoming matches.",
                  style:
                      AppStyles.primaryTextStyle().copyWith(fontSize: 16.sp)),
            ],
          ),
        ),
      ],
    );
  }
}

class OnboardingPage3 extends StatelessWidget {
  final OnboardingController onboardingController = Get.find();

  OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          children: [
            SizedBox(height: getHeight(55)),
            Image.asset(
              onboardingController.centerImage.value,
              height: getHeight(258),
              width: getWidth(326),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: onboardingController.swapLeft,
                  child: ClipRect(
                    child: Align(
                      alignment: Alignment.centerRight,
                      widthFactor: 0.3,
                      child: Image.asset(
                        onboardingController.leftImage.value,
                        height: getHeight(240),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onboardingController.swapRight,
                  child: ClipRect(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      widthFactor: 0.3,
                      child: Image.asset(
                        onboardingController.rightImage.value,
                        height: getHeight(240),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(20)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("FIND THE BEST VENUE",
                      style: AppStyles.primaryTextStyle().copyWith(
                          fontSize: 26.sp, fontWeight: FontWeight.w600)),
                  Text("Play at your selected venue.",
                      style: AppStyles.primaryTextStyle()
                          .copyWith(fontSize: 16.sp)),
                ],
              ),
            ),
          ],
        ));
  }
}
