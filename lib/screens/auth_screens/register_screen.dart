import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/screens/auth_screens/controller/auth_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class RegisterScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(30)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(58)),
              Center(
                child: Image.asset(
                  kLogo,
                  height: getHeight(98),
                  width: getWidth(182),
                  color: kPrimaryColor,
                ),
              ),
              SizedBox(height: getHeight(25)),
              Text(
                "Sign Up",
                style: AppStyles.primaryTextStyle().copyWith(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text("To join the iGetSporty Community.",
                  style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(25)),
              Text("Phone Number", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              CustomTextField(
                controller: authController.registerPhoneController,
                hintText: "Phone Number",
                textInputType: TextInputType.phone,
                prefix: Padding(
                  padding: EdgeInsets.symmetric(vertical: getHeight(17)),
                  child: Image.asset(
                    kCallIcon,
                    height: getHeight(18),
                    width: getWidth(18),
                  ),
                ),
              ),
              SizedBox(height: getHeight(12)),
              Text("Email", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              CustomTextField(
                controller: authController.registerEmailController,
                hintText: "Email",
                textInputType: TextInputType.text,
                prefix: Padding(
                  padding: EdgeInsets.symmetric(vertical: getHeight(17)),
                  child: Image.asset(
                    kEmailIcon,
                    height: getHeight(18),
                    width: getWidth(18),
                  ),
                ),
              ),
              SizedBox(height: getHeight(12)),
              Text("Password", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              Obx(() => CustomTextField(
                    controller: authController.registerPasswordController,
                    hintText: "Password",
                    isObscure: authController.isObsecureSignUpVisible.value,
                    prefix: Padding(
                      padding: EdgeInsets.symmetric(vertical: getHeight(17)),
                      child: Image.asset(
                        kKeyIcon,
                        height: getHeight(18),
                        width: getWidth(18),
                      ),
                    ),
                    suffix: InkWell(
                      onTap: () {
                        authController.isObsecureSignUpVisible.value =
                            !authController.isObsecureSignUpVisible.value;
                      },
                      child: Icon(
                        authController.isObsecureSignUpVisible.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: kGreyColor,
                        size: 18.sp,
                      ),
                    ),
                  )),
              SizedBox(height: getHeight(12)),
              Text("User Type", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(6)),
              GestureDetector(
                onTap: () {
                  showUserTypeDialog();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
                  height: getHeight(55),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: kPrimaryColor),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        kUserIcon,
                        height: getHeight(18),
                        width: getWidth(18),
                      ),
                      SizedBox(width: getWidth(20)),
                      Obx(() => Text(
                            authController.selectedUserType.value.isEmpty
                                ? 'Select type'
                                : authController.selectedUserType.value,
                            style: AppStyles.greyTextStyle().copyWith(
                                color: authController
                                        .selectedUserType.value.isEmpty
                                    ? kGreyColor
                                    : kBlackTextColor),
                          )),
                      const Spacer(),
                      const Icon(Icons.keyboard_arrow_down, color: kGreyColor),
                    ],
                  ),
                ),
              ),
              SizedBox(height: getHeight(25)),
              Obx(() => authController.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: kPrimaryColor,
                      ),
                    )
                  : CustomButton(
                      title: "Sign Up",
                      onTap: () {
                        authController.signUp();
                      },
                    )),
              SizedBox(height: getHeight(20)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Transform.flip(
                    flipX: true,
                    child: Container(
                      height: getHeight(1),
                      width: getWidth(98),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          kGreyShadeColor.withOpacity(0.75),
                          kGreyShadeColor.withOpacity(0),
                        ]),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: getWidth(8)),
                    child: Text(
                      "Or continue with",
                      style:
                          AppStyles.greyTextStyle().copyWith(fontSize: 14.sp),
                    ),
                  ),
                  Container(
                    height: getHeight(1),
                    width: getWidth(98),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                        kGreyShadeColor.withOpacity(0.75),
                        kGreyShadeColor.withOpacity(0),
                      ]),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(30)),
              GestureDetector(
                onTap: () {},
                child: Center(
                  child: Image.asset(
                    kGoogleIcon,
                    height: getHeight(30),
                    width: getWidth(30),
                  ),
                ),
              ),
              SizedBox(height: getHeight(21)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: AppStyles.greyTextStyle().copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(kLoginScreenRoute);
                    },
                    child: Text(
                      "Sign in",
                      style: AppStyles.primaryTextStyle().copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getHeight(21)),
            ],
          ),
        ),
      ),
    );
  }

  void showUserTypeDialog() {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: getWidth(315),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(15), vertical: getHeight(10)),
          decoration: const BoxDecoration(
            color: kWhiteColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Venue Owner',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  authController.selectedUserType.value = 'Venue Owner';
                  Get.back();
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Player',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  authController.selectedUserType.value = 'Player';
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
