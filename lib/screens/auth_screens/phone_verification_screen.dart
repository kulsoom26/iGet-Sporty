import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/auth_screens/controller/phone_verfication_controller.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:sporty_app/utils/app_colors.dart';

class PhoneVerificationScreen extends StatelessWidget {
  final PhoneVerificationController phoneVerificationController = Get.find();

  PhoneVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: getHeight(125)),
              Text(
                "Confirm Account",
                style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Please enter the code",
                style: AppStyles.greyTextStyle()
                    .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: getHeight(116)),
              Pinput(
                length: 4,
                onChanged: (value) {
                  phoneVerificationController.verificationCode.value = value;
                },
                defaultPinTheme: PinTheme(
                  width: getWidth(56),
                  height: getHeight(56),
                  textStyle: AppStyles.blackTextStyle().copyWith(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: kGreyColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  width: getWidth(56),
                  height: getHeight(56),
                  textStyle: AppStyles.blackTextStyle().copyWith(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: kPrimaryColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                showCursor: true,
              ),
              SizedBox(height: getHeight(135)),
              Obx(() {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Code expires in ",
                          style: AppStyles.greyTextStyle().copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "${(phoneVerificationController.timerValue.value ~/ 60).toString().padLeft(2, '0')}:${(phoneVerificationController.timerValue.value % 60).toString().padLeft(2, '0')}",
                          style: AppStyles.blackTextStyle().copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: getHeight(6)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Didn't receive code? ",
                          style: AppStyles.primaryTextStyle().copyWith(
                            fontSize: 16.sp,
                            color: kGreyColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Obx(
                          () => phoneVerificationController.isResend.value
                              ? const CircularProgressIndicator(
                                  color: kPrimaryColor,
                                )
                              : GestureDetector(
                                  onTap: () {
                                    if (phoneVerificationController
                                            .timerValue.value ==
                                        0) {
                                      phoneVerificationController.resendCode();
                                    }
                                  },
                                  child: Text(
                                    "Resend Code",
                                    style:
                                        AppStyles.primaryTextStyle().copyWith(
                                      fontSize: 16.sp,
                                      color: phoneVerificationController
                                                  .timerValue.value ==
                                              0
                                          ? kPrimaryColor
                                          : kGreyColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  )),
                        ),
                      ],
                    ),
                  ],
                );
              }),
              SizedBox(height: getHeight(126)),
              Obx(() => phoneVerificationController.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: kPrimaryColor,
                      ),
                    )
                  : CustomButton(
                      title: "Confirm",
                      onTap: () {
                        phoneVerificationController.verifyOtp();
                      },
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
