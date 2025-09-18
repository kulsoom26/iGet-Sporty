import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/models/review_model.dart';
import 'package:sporty_app/screens/Player/ratings_and_review/controller/rating_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class RatingsAndReviewScreen extends StatelessWidget {
  final ReviewController controller = Get.find();
  final List<ReviewModel> reviews = Get.arguments;

  RatingsAndReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Ratings And Reviews'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            children: [
              SizedBox(height: getHeight(37)),
              _builReviewList(),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _builReviewList() {
    return reviews.isEmpty
        ? const Center(
            child: Text('No reviews'),
          )
        : ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: getWidth(10)),
                child: _buildReviewCard(reviews[index]),
              );
            },
          );
  }

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.asset(
                  review.userImage,
                  height: getHeight(45),
                  width: getWidth(45),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: getWidth(16)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.userName,
                    style: AppStyles.greyTextStyle()
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: getWidth(2)),
                  Text(
                    controller.formatTimeAgo(review.dateTime),
                    style: AppStyles.greyTextStyle().copyWith(fontSize: 13.sp),
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(Icons.star,
                      color: index < review.rating ? kPrimaryColor : kGreyColor,
                      size: 18.sp),
                ),
              ),
            ],
          ),
          SizedBox(height: getHeight(14)),
          Text(
            review.reviewDetail,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.blackTextStyle(),
          ),
        ],
      ),
    );
  }
}
