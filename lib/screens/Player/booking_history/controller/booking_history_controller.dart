import 'dart:developer';

import 'package:get/get.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/services/booking_services.dart';

class BookingHistoryController extends GetxController {
  var bookedVenues = <VenueModelPlayer>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookingHistory();
  }

  Future<void> fetchBookingHistory() async {
    try {
      final response = await BookingServices.viewBookingHistory();
      if (response['success'] == true && response['message'] != null) {
        final messageObj = response['message'];
        if (messageObj['success'] == true && messageObj['data'] != null) {
          List<dynamic> bookings = messageObj['data'];
          bookedVenues.value = bookings
              .where((booking) => booking['venue'] != null)
              .map<VenueModelPlayer>(
                  (booking) => VenueModelPlayer.fromJson(booking['venue']))
              .toList();
        } else {
          bookedVenues.clear();
        }
      } else {
        bookedVenues.clear();
      }
    } catch (e) {
      log("Error fetching booking history: $e");
      bookedVenues.clear();
    }
  }
}
