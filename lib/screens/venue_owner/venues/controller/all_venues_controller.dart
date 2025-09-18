import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/services/venue_services.dart';

class AllVenuesController extends GetxController {
  var venuesList = <Venue>[].obs;
  var isLoading = false.obs;
  var isDeleting = false.obs;
  RxString venueId = "".obs;

  Future<void> getAllVenues() async {
    try {
      isLoading(true);

      Map<String, dynamic> response = await VenueServices.viewAllVenues();

      if (response['success'] == true &&
          response['data']['status'] == "success") {
        var data = response['data']['data'];
        if (data != null) {
          venuesList.value = List<Venue>.from(
            data.map((venue) => Venue.fromJson(venue)),
          );
        }
      } else {
        _handleError(response['data']['message'] ?? 'Something went wrong');
      }
    } catch (e, stackTrace) {
      log('Error: $e\n$stackTrace');
      _handleError('Failed to fetch venue.');
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteVenue(String id) async {
    try {
      isDeleting(true);
      venueId.value = id;

      Map<String, dynamic> response = await VenueServices.deleteVenue(id);

      if (response['success'] == true &&
          response['data']['status'] == "success") {
        venuesList.removeWhere((venue) => venue.id == id);
        showCustomSnackbar('Success', response['data']['message'],
            backgroundColor: Colors.green);
      } else {
        _handleError(response['data']['message'] ?? 'Something went wrong');
      }
    } catch (e, stackTrace) {
      log('Error: $e\n$stackTrace');
      _handleError('Failed to delete venue.');
    } finally {
      isDeleting(false);
      venueId.value = '';
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
