import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/booking_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/user_model.dart' show UserModel;
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/screens/Player/favorites/controller/favorite_controller.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/venue_services.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart' show kChatScreenScreenRoute;

class VenueBookingController extends GetxController {
  late VenueModelPlayer venue;
  final FavoriteController favController = Get.find();
  var selectedSports = <SportsModel>[].obs;
  late UserModel userData;
  final PreferencesService prefs = PreferencesService();

  Future<void> getUserData() async {
    try {
      userData = (await prefs.getUserModel())!;
    } catch (e) {
      log('Error fetching user data: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    getUserData();

    venue = Get.arguments;
  }

  void toggleSportSelection(SportsModel sport) {
    if (selectedSports.contains(sport)) {
      selectedSports.remove(sport);
    } else {
      selectedSports.add(sport);
    }
  }

  var selectedDate = ''.obs;
  var selectedTimeSlot = ''.obs;
  var fromTime = ''.obs;
  var toTime = ''.obs;

  // void toggleFavourite() {
  //   venue.isFavourite.toggle();
  //   // favController.toggleFavorite(venue);
  // }

  Future<void> chooseDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate != null) {
      final formattedDate = DateFormat('dd MMM, yyyy').format(pickedDate);
      selectedDate.value = formattedDate;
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

  void selectTimeSlot(String slot) {
    selectedTimeSlot.value = slot;
    Get.back();
  }

  Future<void> submit() async {
  if (selectedSports.isEmpty) {
    showCustomSnackbar(
      'Error',
      'Please select at least one sport',
    );
    return;
  }

  if (selectedDate.value.isEmpty) {
    showCustomSnackbar(
      'Error',
      'Please select a date',
    );
    return;
  }

  if (selectedTimeSlot.value.isEmpty) {
    showCustomSnackbar(
      'Error',
      'Please select a time slot',
    );
    return;
  }

  final result = await VenueServices.createRequest(
    venueId: venue.id,
    date: selectedDate.value,
    timeFrom: fromTime.value,  
    timeTo: toTime.value,      
  );

  if (result["status"] == "success") {
    showCustomSnackbar(
      'Success',
      result["message"],
      backgroundColor: Colors.green,
    );
    print(result["message"]);
  } else {
    print(result["message"]);
  }

  final hourDifference = calculateHourDifference(fromTime.value, toTime.value);
  if (hourDifference <= 0) {
    showCustomSnackbar(
      'Error',
      'Invalid time range. "To" time must be after "From" time.',
    );
    return;
  }

  int totalAmount = (hourDifference * venue.pricePerHour).toInt();

  BookingModel booking = BookingModel(
    userName: userData.name!,
    userImg: userData.profilePicture!,
    sports: selectedSports.map((sport) => sport).toList(),
    date: selectedDate.value,
    timeSlot: selectedTimeSlot.value, 
    totalAmount: totalAmount ,         
  );

  Get.toNamed(
    kChatScreenScreenRoute,
    arguments: {'booking': booking, 'isOwner': false},
  );
}

  double calculateHourDifference(String start, String end) {
  final format = DateFormat("HH:mm");  
  final startTime = format.parse(start);
  final endTime = format.parse(end);
  final differenceInHours = endTime.difference(startTime).inMinutes / 60.0;
  return differenceInHours;
}
}
