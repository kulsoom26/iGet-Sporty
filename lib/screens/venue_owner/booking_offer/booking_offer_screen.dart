import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/screens/venue_owner/booking_offer/controller/booking_offer_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class BookingOfferScreen extends StatelessWidget {
  final BookingOfferController controller = Get.find();
  BookingOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Booking Offer'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(65)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Text('Total Price',
                  style: AppStyles.blackTextStyle()
                      .copyWith(fontWeight: FontWeight.w600)),
            ),
            SizedBox(height: getHeight(7)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: CustomTextField(
                height: 48,
                controller: controller.priceController,
                hintText: 'Enter price',
                textInputType: TextInputType.number,
              ),
            ),
            SizedBox(height: getHeight(41)),
            Stack(
              children: [
                SizedBox(
                  height: getHeight(324),
                  width: double.infinity,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: getWidth(16)),
                  padding: EdgeInsets.symmetric(
                      horizontal: getWidth(12), vertical: getHeight(12)),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: kGreyShade1Color)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.calendar_today,
                              color: Colors.black, size: getWidth(20)),
                          SizedBox(width: getWidth(17)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Booking Date & Time',
                                  style: AppStyles.blackTextStyle()
                                      .copyWith(fontWeight: FontWeight.w700)),
                              SizedBox(height: getHeight(3)),
                              Text(
                                  '${controller.booking.date}\n${controller.booking.timeSlot}',
                                  style: AppStyles.blackTextStyle()),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: getHeight(12)),
                      const Divider(height: 0, color: kGreyShade1Color),
                      SizedBox(height: getHeight(12)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.payment,
                              color: Colors.black, size: getWidth(20)),
                          SizedBox(width: getWidth(17)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Payment Details',
                                  style: AppStyles.blackTextStyle()
                                      .copyWith(fontWeight: FontWeight.w700)),
                              SizedBox(height: getHeight(3)),
                              Text('One time',
                                  style: AppStyles.blackTextStyle()),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: getHeight(4)),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
                    decoration: BoxDecoration(
                        color: kPrimaryColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: const Offset(0, 7),
                            color: kBlackColor.withOpacity(0.2),
                            blurRadius: 20,
                            spreadRadius: 0,
                          )
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: getHeight(25)),
                        Text('Payment Info',
                            style: AppStyles.whiteTextStyle().copyWith(
                                fontSize: 16.sp, fontWeight: FontWeight.w600)),
                        SizedBox(height: getHeight(12)),
                        // _buildPriceRow('Venue Price', controller.venuePrice),
                        _buildPriceRow(
                            'Platform Charges', controller.platformCharges),
                        // _buildPriceRow('Payment Total', controller.totalPrice,
                        //     isBold: true),
                        SizedBox(height: getHeight(15)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(114)),
            Center(
              child: CustomButton(
                title: 'Send Offer',
                onTap: () {
                  controller.sendOffer();
                },
              ),
            ),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, RxDouble price, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: getHeight(5)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppStyles.whiteTextStyle().copyWith(
              fontSize: 16.sp,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          Obx(() => Text(
                price.value.toStringAsFixed(0),
                style: AppStyles.blackTextStyle().copyWith(
                  fontSize: isBold ? 20.sp : 16.sp,
                  color: Colors.white,
                  fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
                ),
              )),
        ],
      ),
    );
  }
}
