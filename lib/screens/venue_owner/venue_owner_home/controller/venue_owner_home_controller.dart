import 'dart:developer';

import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/request_model.dart';
import 'package:sporty_app/services/owner_services.dart';

class VenueOwnerHomeController extends GetxController {
  var isLoading = false.obs;
  var upcomingBookings = <RequestModel>[].obs;

  Future<void> getAllRequests() async {
    try {
      isLoading(true);

      Map<String, dynamic> response = await OwnerServices.getAllRequests();
      log('ress $response');
      if (response['success'] == true &&
          response['data']['status'] == "success") {
        var data = response['data']['data'];
        if (data != null) {
          upcomingBookings.value = List<RequestModel>.from(
            data
                .where((venue) => venue['status'] == 'Pending')
                .map((venue) => RequestModel.fromJson(venue)),
          );
        }
      } else {
        _handleError(response['data']['message'] ?? 'Something went wrong');
      }
    } catch (e, stackTrace) {
      log('Error: $e\n$stackTrace');
      _handleError('Failed to get requests.');
    } finally {
      isLoading(false);
    }
  }

  // void declineBooking(BookingModel booking) {
  //   upcomingBookings.remove(booking);
  // }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
