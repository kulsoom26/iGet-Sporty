import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/services/auth_services.dart';
import 'package:sporty_app/utils/app_strings.dart';

class ForgotPasswordController extends GetxController {
  var isLoading = false.obs;
  var emailController = TextEditingController();

  Future<void> sendOTP() async {
    try {
      isLoading(true);

      Map<String, dynamic> response = await AuthRequest.sendOtp(body: {
        'email': emailController.text.trim(),
      });

      if (response['success'] == true) {
        Get.toNamed(kPhoneVerificationScreenRoute,
            arguments: {'email': emailController.text.trim()});
        showCustomSnackbar(
          "Success",
          response['message'],
          backgroundColor: Colors.green,
        );
      } else {
        _handleError(response['message'] ?? 'Something went wrong');
      }
    } catch (e) {
      print(e.toString());
      _handleError('Failed to send OTP. Please try again.');
    } finally {
      isLoading(false);
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
