import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/services/auth_services.dart';
import 'package:sporty_app/utils/app_strings.dart';

class PhoneVerificationController extends GetxController {
  var verificationCode = ''.obs;
  var timerValue = 600.obs;
  Timer? _timer;
  var isLoading = false.obs;
  var isResend = false.obs;
  var isObsecurePass = true.obs;
  final TextEditingController newPasswordController = TextEditingController();

  String email = Get.arguments['email'];

  void startTimer() {
    if (_timer != null) {
      _timer!.cancel();
    }
    timerValue.value = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerValue.value > 0) {
        timerValue.value--;
      } else {
        _timer!.cancel();
      }
    });
  }

  Future<void> verifyOtp() async {
    if (verificationCode.value.length != 4) {
      showCustomSnackbar('Error', 'Please enter a 4-digit verification code');
    } else {
      try {
        isLoading(true);

        Map<String, dynamic> response = await AuthRequest.verifyEmail(
            body: {'email': email, 'otp': verificationCode.value});

        if (response['success'] == true) {
          Get.toNamed(kNewPasswordScreenRoute, arguments: {'email': email});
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
  }

  Future<void> createPassword() async {
    try {
      isLoading(true);

      Map<String, dynamic> response = await AuthRequest.forgotPassword(
          body: {'email': email, 'password': newPasswordController.text});

      if (response['success'] == true) {
        Get.offAllNamed(kLoginScreenRoute);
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

  Future<void> resendCode() async {
    try {
      isResend(true);

      Map<String, dynamic> response = await AuthRequest.sendOtp(body: {
        'email': email,
      });

      if (response['success'] == true) {
        showCustomSnackbar(
          "Success",
          response['message'],
          backgroundColor: Colors.green,
        );
        startTimer();
      } else {
        _handleError(response['message'] ?? 'Something went wrong');
      }
    } catch (e) {
      print(e.toString());
      _handleError('Failed to send OTP. Please try again.');
    } finally {
      isResend(false);
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
