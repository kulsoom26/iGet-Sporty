import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/Player/ratings_and_review/controller/rating_controller.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:sporty_app/utils/app_colors.dart';

class ReviewDialog extends StatelessWidget {
  final int index;
  final ReviewController controller = Get.put(ReviewController());

  ReviewDialog({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(24), vertical: getHeight(24)),
        child: SizedBox(
          width: getWidth(375),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.close, size: 18.sp),
                    onPressed: () => Get.back(),
                  ),
                  Text(
                    'Give a Review',
                    style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: getWidth(40)),
                ],
              ),
              SizedBox(height: getHeight(24)),
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        onPressed: () => controller.updateRating(index + 1),
                        icon: Icon(
                          Icons.star,
                          color: index < controller.rating.value
                              ? kPrimaryColor
                              : kWhiteShade1Color,
                          size: 26.sp,
                        ),
                      );
                    }),
                  )),
              SizedBox(height: getHeight(30)),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Detail Review',
                  style: AppStyles.blackTextStyle().copyWith(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: getHeight(8)),
              TextField(
                controller: controller.reviewController,
                maxLines: 4,
                decoration: InputDecoration(
                    fillColor: kPrimaryColor,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                    hintText: 'Write your review...',
                    hintStyle: AppStyles.whiteTextStyle().copyWith()),
                style: AppStyles.whiteTextStyle().copyWith(fontSize: 16.sp),
              ),
              SizedBox(height: getHeight(30)),
              CustomButton(
                height: 56,
                width: double.infinity,
                title: 'Give Review',
                onTap: () {
                  controller.submitReview(index);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
