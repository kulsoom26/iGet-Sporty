import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/screens/Player/my_sporties/controller/sporties_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';

class ReviewController extends GetxController {
  RxInt rating = 0.obs;
  TextEditingController reviewController = TextEditingController();

  void updateRating(int value) {
    rating.value = value;
  }

  void submitReview(int index) {
    final SportiesController sportiesController = Get.find();
    if (rating.value > 0 && reviewController.text.isNotEmpty) {
      sportiesController.groups[index].owner!.customerReviews!.add(ReviewModel(
        userName: 'John Smith',
        dateTime: DateTime.now().subtract(const Duration(minutes: 1)),
        userImage: kUserImg,
        rating: rating.value.toDouble(),
        reviewDetail: reviewController.text,
      ));
      Get.back();
      showCustomSnackbar(
          'Review Submitted', 'Your review has been submitted successfully',
          backgroundColor: kPrimaryColor);
    } else {
      showCustomSnackbar('Incomplete', 'Please provide a rating and review.');
    }
  }

  String formatTimeAgo(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return DateFormat('d MMM y').format(time);
    }
  }

  @override
  void onClose() {
    reviewController.dispose();
    super.onClose();
  }
}
