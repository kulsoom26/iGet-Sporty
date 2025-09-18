import 'dart:developer';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/services/auth_services.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/utils/app_strings.dart';

class AuthController extends GetxController {
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();

  final TextEditingController registerPhoneController = TextEditingController();
  final TextEditingController registerEmailController = TextEditingController();
  final TextEditingController registerPasswordController =
      TextEditingController();
  final PreferencesService prefs = PreferencesService();

  var selectedUserType = ''.obs;
  var isObsecureLoginPass = true.obs;
  var isObsecureSignUpVisible = true.obs;
  var isLoading = false.obs;

  Future<void> login() async {
    String email = loginEmailController.text.trim();
    String password = loginPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showCustomSnackbar("Error", "Please fill in all fields");
    } else {
      try {
        isLoading(true);

        Map<String, dynamic> response = await AuthRequest.login(body: {
          'email': loginEmailController.text,
          'password': loginPasswordController.text,
        });

        if (response['success'] == true) {
          var user = response['data']['user'];
          final userResponseModel =
              UserModel.fromJson(response['data']['user']);

          prefs.setUserLogin(true);
          prefs.setUserType(user['role']);
          log('user ${user['_id']}');
          prefs.saveUserModel(userResponseModel);

          prefs.setUserToken(response['data']['authToken']);

          if (user['role'] == "Player") {
            Get.offAllNamed(kPlayerBottomBarScreenRoute);
          } else {
            Get.offAllNamed(kVenueOwnerBottomBarScreenRoute);
          }

          showCustomSnackbar(
            "Success",
            response['message'],
            backgroundColor: Colors.green,
          );
        } else {
          _handleError(response['message'] ?? 'Something went wrong');
        }
      } catch (e) {
        log(e.toString());
        _handleError('Failed to sign in. Please try again.');
      } finally {
        isLoading(false);
      }
    }
  }

  Future<void> signUp() async {
    String phone = registerPhoneController.text.trim();
    String password = registerPasswordController.text.trim();
    String email = registerEmailController.text.trim();
    String userType = selectedUserType.value == 'Venue Owner'
        ? 'Owner'
        : selectedUserType.value;

    if (phone.isEmpty ||
        password.isEmpty ||
        userType.isEmpty ||
        email.isEmpty) {
      showCustomSnackbar("Error", "Please fill in all fields");
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email)) {
      showCustomSnackbar("Error", "Please enter a valid email address");
    } else {
      try {
        isLoading(true);
        //  String url = await HttpServiceManager.uploadUserProfileImage(
        //     File(profileImage.value));
        //      String cnicFrontUrl = await HttpServiceManager.uploadUserProfileImage(
        //     File(frontCnicImage.value));
        //      String cnicBackUrl = await HttpServiceManager.uploadUserProfileImage(
        //     File(backCnicImage.value));
        // if (url != '') {
        Map<String, dynamic> response = await AuthRequest.signUp(
          {
            'phoneNumber': phone,
            'role': userType,
            'email': email,
            'password': password
          },
        );
        log('res $response');
        if (response['success'] == true) {
          var user = response['data']['user'];
          final userResponseModel =
              UserModel.fromJson(response['data']['user']);

          prefs.setUserLogin(true);
          prefs.setUserType(user['role']);
          prefs.saveUserModel(userResponseModel);
          prefs.setUserToken(response['data']['authToken']);
          if (user['role'] == "Player") {
            Get.toNamed(kPlayerProfileScreenRoute, arguments: false);
          } else {
            Get.toNamed(kVenueOwnerProfileScreenRoute);
          }
          showCustomSnackbar(
            "Success",
            response['message'],
            backgroundColor: Colors.green,
          );
        } else {
          _handleError(response['message'] ?? 'Something went wrong');
        }
        // } else {
        //   _handleError('Failed to upload image');
        // }
      } catch (e) {
        print(e.toString());
        _handleError('Failed to sign up. Please try again.');
      } finally {
        isLoading(false);
      }
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }

  @override
  void dispose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();

    registerPhoneController.dispose();
    registerPasswordController.dispose();
    registerEmailController.dispose();

    super.dispose();
  }
}
