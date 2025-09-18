import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sporty_app/models/booking_model.dart';

class BookingOfferController extends GetxController {
  late BookingModel booking;
  var totalPrice = 0.obs;
  var venuePrice = 0.obs;
  final platformCharges = 500.0.obs;

  late TextEditingController priceController;

  @override
  void onInit() {
    super.onInit();
    booking = Get.arguments as BookingModel;

    totalPrice.value = (booking.totalAmount + platformCharges.value) as int;
    venuePrice.value = booking.totalAmount;

    priceController =
        TextEditingController(text: booking.totalAmount.toString());

    priceController.addListener(() {
      updatePrice();
    });
  }

  void updatePrice() {
    venuePrice.value =
        int.tryParse(priceController.text) ?? booking.totalAmount;
    totalPrice.value = (venuePrice.value + platformCharges.value) as int;
  }

  void sendOffer() {
    booking.totalAmount = totalPrice.value;
    Get.back();
    refresh();
  }

  @override
  void onClose() {
    priceController.dispose();
    super.onClose();
  }
}
