import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/screens/auth_screens/controller/phone_verfication_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class NewPasswordScreen extends StatelessWidget {
  final PhoneVerificationController controller = Get.find();

  NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(30)),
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
                  child: Text("Enter your new password",
                      style: AppStyles.greyTextStyle())),
              SizedBox(height: getHeight(133)),
              Text("New Password", style: AppStyles.greyTextStyle()),
              SizedBox(height: getHeight(12)),
              Obx(
                () => CustomTextField(
                  controller: controller.newPasswordController,
                  hintText: "New Password",
                  isObscure: controller.isObsecurePass.value,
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
                        controller.isObsecurePass.value =
                            !controller.isObsecurePass.value;
                      },
                      child: Icon(
                        controller.isObsecurePass.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: kGreyColor,
                        size: 18.sp,
                      )),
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
                        controller.createPassword();
                      },
                    )),
              SizedBox(height: getHeight(14)),
            ],
          ),
        ),
      ),
    );
  }
}
