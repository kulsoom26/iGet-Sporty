import 'dart:developer';

import 'package:get/get.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/models/sports_model.dart';

import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../services/venue_services.dart';

class VenuesController extends GetxController {
  var venues = <VenueModelPlayer>[].obs;
  var popularVenues = <VenueModelPlayer>[].obs;
  var filteredVenues = <VenueModelPlayer>[].obs;
  var selectedSport = 0.obs;
  var searchQuery = ''.obs;
  var isLoading = false.obs;
  var userModel = Rxn<UserModel>();

  @override
  void onInit() async {
    super.onInit();
    await getAllVenues();
    filterVenues();
  }

  /// Updated filtering logic:
  /// If a search query is entered, filter only by venue name.
  /// Otherwise, filter by the currently selected sport.
  void filterVenues() {
    if (searchQuery.value.isNotEmpty) {
      filteredVenues.value = venues.where((venue) {
        return venue.name.toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    } else {
      var sport = sportsList[selectedSport.value].name;
      filteredVenues.value = venues.where((venue) {
        return venue.sports.any((category) => category == sport);
      }).toList();
    }
  }

  void toggleFavourite(VenueModel venue) {
    venue.isFavourite.toggle();
  }

  void selectSport(int index) {
    selectedSport.value = index;
    filterVenues();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    filterVenues();
  }

  Future<void> getAllVenues() async {
    try {
      isLoading(true);
      Map<String, dynamic> response = await VenueServices.viewAllVenuesPlayer();
      if (response['success'] == true &&
          response['data']['status'] == "success") {
        var data = response['data']['data'];
        if (data != null) {
          venues.value = List<VenueModelPlayer>.from(
            data.map((venue) => VenueModelPlayer.fromJson(venue)),
          );
          popularVenues.value = venues.where((venue) => venue.rating >= 3).toList();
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

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }

  void updateUser(UserModel user) {
    userModel.value = user;
  }
}
