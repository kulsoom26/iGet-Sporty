import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/input_formatters.dart';
import 'package:sporty_app/screens/Player/payment/controller/card_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class AddCardScreen extends StatelessWidget {
  final CardController controller = Get.find();
  AddCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Add a Card'),
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(60)),
            Text('Name on card', style: AppStyles.greyTextStyle()),
            SizedBox(height: getHeight(7)),
            CustomTextField(
              height: 48,
              controller: controller.nameController,
              hintText: 'John doe',
            ),
            SizedBox(height: getHeight(7)),
            Text('Card number', style: AppStyles.greyTextStyle()),
            SizedBox(height: getHeight(7)),
            CustomTextField(
              height: 48,
              controller: controller.cardNumberController,
              prefix: const Icon(
                Icons.credit_card,
                color: kGreyColor,
              ),
              hintText: '',
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                CardNumberInputFormatter(),
              ],
            ),
            SizedBox(height: getHeight(24)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Exp. Date', style: AppStyles.greyTextStyle()),
                    SizedBox(height: getHeight(7)),
                    CustomTextField(
                      width: 160,
                      height: 48,
                      controller: controller.expiryDateController,
                      hintText: 'MM/YY',
                      textInputType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        ExpiryDateInputFormatter(),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('CVV', style: AppStyles.greyTextStyle()),
                    SizedBox(height: getHeight(7)),
                    CustomTextField(
                      width: 160,
                      height: 48,
                      controller: controller.cvvController,
                      textInputType: TextInputType.number,
                      hintText: '123',
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: getHeight(320)),
            Center(
              child: CustomButton(
                width: 330,
                height: 56,
                title: 'Add',
                onTap: () {
                  controller.addCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
