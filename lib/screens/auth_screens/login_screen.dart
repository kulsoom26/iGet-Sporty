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

class LoginScreen extends StatelessWidget {
  final AuthController authController = Get.find();

  LoginScreen({super.key});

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
              SizedBox(height: getHeight(57)),
              Text(
                "Welcome Back!",
                style: AppStyles.primaryTextStyle().copyWith(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text("Let's get you back on ground.",
                  style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(32)),
              Text("Email", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              CustomTextField(
                controller: authController.loginEmailController,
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
              SizedBox(height: getHeight(18)),
              Text("Password", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              Obx(
                () => CustomTextField(
                  controller: authController.loginPasswordController,
                  hintText: "Password",
                  isObscure: authController.isObsecureLoginPass.value,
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
                        authController.isObsecureLoginPass.value =
                            !authController.isObsecureLoginPass.value;
                      },
                      child: Icon(
                        authController.isObsecureLoginPass.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: kGreyColor,
                        size: 18.sp,
                      )),
                ),
              ),
              SizedBox(height: getHeight(8)),
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {
                    Get.toNamed(kForgotPasswordScreenRoute);
                  },
                  child: Text(
                    "Forgot Password?",
                    style: AppStyles.greyTextStyle().copyWith(
                      fontSize: 13.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(height: getHeight(53)),
              Obx(() => authController.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: kPrimaryColor,
                      ),
                    )
                  : CustomButton(
                      title: "Let's Get Sporty",
                      onTap: () {
                        authController.login();
                      },
                    )),
              SizedBox(height: getHeight(14)),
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
                      ])),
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
                    ])),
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
              SizedBox(height: getHeight(28)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: AppStyles.greyTextStyle().copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(kRegisterScreenRoute);
                    },
                    child: Text(
                      "Sign up",
                      style: AppStyles.primaryTextStyle().copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
