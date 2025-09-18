import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/card_model.dart';
import 'package:sporty_app/screens/Player/payment/controller/card_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

// ignore: must_be_immutable
class PaymentScreen extends StatelessWidget {
  final CardController controller = Get.find();
  final double totalAmount = 5000;

  PaymentScreen({super.key});

  RxBool isTermsAccepted = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Payment'),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPaymentInfoSection(),
            SizedBox(height: getHeight(21)),
            _buildCards(),
            SizedBox(height: getHeight(15)),
            _buildTermsCheckbox(),
            SizedBox(height: getHeight(20)),
            InkWell(
              onTap: () {
                Get.toNamed(kAddCardScreenRoute);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    kAddCardIcon,
                    height: getHeight(24),
                    width: getWidth(24),
                  ),
                  SizedBox(width: getWidth(20)),
                  Text(
                    'Add Card',
                    style: AppStyles.greyTextStyle()
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            SizedBox(height: getHeight(30)),
            _buildPayNowButton(context),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentInfoSection() {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: getWidth(12), vertical: getHeight(23)),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kGreyShade1Color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Payment Info',
              style: AppStyles.blackTextStyle()
                  .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600)),
          SizedBox(height: getHeight(12)),
          _buildPaymentDetailRow('Total Price', '$totalAmount PKR'),
          SizedBox(height: getHeight(10)),
          _buildPaymentDetailRow('Payment Total', '$totalAmount', isBold: true),
        ],
      ),
    );
  }

  Widget _buildPaymentDetailRow(String title, String value,
      {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: isBold
              ? AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w700, fontSize: 16.sp)
              : AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w400, fontSize: 16.sp),
        ),
        Text(
          value,
          style: isBold
              ? AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w700, fontSize: 18.sp)
              : AppStyles.blackTextStyle()
                  .copyWith(fontWeight: FontWeight.w400, fontSize: 16.sp),
        ),
      ],
    );
  }

  Widget _buildCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment Options',
            style: AppStyles.blackTextStyle().copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            )),
        SizedBox(height: getHeight(13)),
        Row(
          children: [
            Radio(
              fillColor: const WidgetStatePropertyAll(kPrimaryColor),
              value: true,
              groupValue: true,
              onChanged: (value) {},
            ),
            Text(
              'Credit Card/Debit Card',
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: getHeight(20)),
        SizedBox(
          height: getHeight(182),
          child: Obx(() {
            if (controller.cards.isEmpty) {
              return const Center(child: Text('No cards available'));
            }

            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.cards.length,
              itemBuilder: (context, index) {
                CardModel card = controller.cards[index];
                return Obx(() => GestureDetector(
                    onTap: () {
                      controller.selectedCardIndex.value = index;
                    },
                    child: _cardContainer(
                      card: card,
                      isSelected: controller.selectedCardIndex.value == index,
                    )));
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _cardContainer({
    required CardModel card,
    required bool isSelected,
  }) {
    return Container(
      height: getHeight(182),
      width: getWidth(343),
      margin: EdgeInsets.only(right: getWidth(16)),
      padding: EdgeInsets.only(
        right: getWidth(12),
        left: getWidth(20),
        top: getHeight(20),
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(kCard),
          fit: BoxFit.cover,
        ),
        border:
            isSelected ? Border.all(color: kSecondaryColor, width: 2) : null,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                card.nameOnCard,
                style: AppStyles.whiteTextStyle().copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.more_vert,
                color: kWhiteColor,
              ),
            ],
          ),
          SizedBox(height: getHeight(50)),
          Text(
            '**** **** **** ${card.cardNumber.substring(11, 15)}',
            style: AppStyles.whiteTextStyle().copyWith(
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: getHeight(10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'VALID\nTHRU',
                    style: AppStyles.whiteTextStyle().copyWith(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(
                    width: getHeight(6),
                  ),
                  Text(
                    card.expiryDate,
                    style: AppStyles.whiteTextStyle().copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Image.asset(
                kCardType,
                height: getHeight(25.59),
                width: getWidth(39.76),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      children: [
        Obx(() => Checkbox(
              value: isTermsAccepted.value,
              activeColor: kPrimaryColor,
              onChanged: (value) {
                isTermsAccepted.value = value!;
              },
            )),
        RichText(
          text: TextSpan(
            text: 'I agree to the ',
            style: AppStyles.greyTextStyle(),
            children: [
              TextSpan(
                text: 'Term of Service ',
                style: AppStyles.primaryTextStyle(),
              ),
              TextSpan(
                text: 'and ',
                style: AppStyles.greyTextStyle(),
              ),
              TextSpan(
                text: 'Privacy\nPolicy',
                style: AppStyles.primaryTextStyle(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPayNowButton(BuildContext context) {
    return CustomButton(
      title: 'Pay Now',
      height: 56,
      width: double.infinity,
      onTap: () {
        if (isTermsAccepted.value && controller.selectedCardIndex.value >= 0) {
          _showPaymentSuccessDialog(context);
        } else {
          showCustomSnackbar('Error',
              'Please accept term and privacy policy and select a card');
        }
      },
    );
  }

  void _showPaymentSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: kWhiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: EdgeInsets.symmetric(
              horizontal: getWidth(31), vertical: getHeight(32)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: getHeight(110),
                width: getWidth(110),
                decoration: BoxDecoration(
                  color: kWhiteColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kGreyShade1Color),
                ),
                child: Center(
                  child: Image.asset(
                    kCheckIcon,
                    height: getHeight(92),
                    width: getWidth(92),
                  ),
                ),
              ),
              SizedBox(height: getHeight(30)),
              Text(
                'Payment Done!',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontWeight: FontWeight.w500, fontSize: 18.sp),
              ),
              SizedBox(height: getHeight(12)),
              Text(
                'Thank you for your payment!',
                style: AppStyles.greyTextStyle(),
              ),
              SizedBox(height: getHeight(30)),
              CustomButton(
                title: 'Back to Home',
                height: 54,
                borderRadius: 8,
                width: double.infinity,
                onTap: () {
                  Get.back();
                  Get.offAndToNamed(kPlayerBottomBarScreenRoute);
                },
              ),
              SizedBox(height: getHeight(16)),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text('Close', style: AppStyles.greyTextStyle()),
              ),
            ],
          ),
        );
      },
    );
  }
}
