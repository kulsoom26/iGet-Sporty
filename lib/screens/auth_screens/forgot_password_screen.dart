import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/screens/auth_screens/controller/forgot_password_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final ForgotPasswordController controller = Get.find();

  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(125)),
              Center(
                child: Text(
                  "Reset Password",
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Center(
                child: Text(
                  "Enter your registered email address",
                  textAlign: TextAlign.center,
                  style: AppStyles.greyTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(height: getHeight(133)),
              Text("Email", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              CustomTextField(
                controller: controller.emailController,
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
              SizedBox(height: getHeight(244)),
              Obx(() => controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: kPrimaryColor,
                      ),
                    )
                  : CustomButton(
                      title: "Confirm",
                      onTap: () {
                        controller.sendOTP();
                      },
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
