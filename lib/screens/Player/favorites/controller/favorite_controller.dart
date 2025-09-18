import 'dart:developer';

import 'package:get/get.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/services/venue_services.dart';

class FavoriteController extends GetxController {
  var favoriteVenues = <VenueModelPlayer>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavoriteVenues();
  }

  Future<void> fetchFavoriteVenues() async {
    try {
      final response = await VenueServices.getSavedVenues();
      if (response['success'] == true) {
        List<dynamic> savedVenuesJson = response['savedVenues'];
        favoriteVenues.value = savedVenuesJson
            .map((venueJson) => VenueModelPlayer.fromJson(venueJson))
            .toList();
      } else {
        favoriteVenues.clear();
      }
    } catch (e) {
      log("Error fetching favorite venues: $e");
      favoriteVenues.clear();
    }
  }
}
