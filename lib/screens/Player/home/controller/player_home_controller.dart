import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/game_model.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/services/venue_services.dart';
import 'package:sporty_app/utils/app_images.dart';

class PlayerHomeController extends GetxController {
  var location = "No location detected".obs;
  var games = <GameModel>[].obs;
  var filteredGames = <GameModel>[].obs;
  var selectedSport = 0.obs;
  var searchQuery = ''.obs;
  var isLoading = false.obs;
  var banners = [
    kBanner1,
    kBanner2,
    kBanner3,
  ].obs;

  late PageController bannerPageController;
  late UserModel userData;
  Timer? bannerTimer;
  final PreferencesService prefs = PreferencesService();
  var isLoaded = false.obs;

  @override
  void onInit() async {
    super.onInit();
    await getUserData();
    isLoaded.value = true;
    bannerPageController = PageController(initialPage: 0);
    startBannerAutoSlide();
  }

  Future<void> getUserData() async {
    try {
      userData = (await prefs.getUserModel())!;
      log(userData.savedVenues!.length.toString());
    } catch (e) {
      log('Error fetching user data: $e');
    }
  }

  Future<void> getAllGames() async {
    try {
      isLoading(true);

      Map<String, dynamic> response = await VenueServices.viewAllGames();

      if (response['success'] == true &&
          response['data']['status'] == "success") {
        var data = response['data']['data'];
        if (data != null) {
          games.value = List<GameModel>.from(
            data.map((venue) => GameModel.fromJson(venue)),
          );
          filterVenues();
        }
      } else {
        _handleError(response['data']['message'] ?? 'Something went wrong');
      }
    } catch (e, stackTrace) {
      log('Error: $e\n$stackTrace');
      _handleError('Failed to fetch games.');
    } finally {
      isLoading(false);
    }
  }

  void startBannerAutoSlide() {
    bannerTimer = Timer.periodic(const Duration(seconds: 2), (Timer timer) {
      int nextPage = bannerPageController.page!.toInt() + 1;
      if (nextPage >= banners.length) {
        nextPage = 0;
      }
      bannerPageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  void filterVenues() {
    var selectedSportName = sportsList[selectedSport.value].name;
    filteredGames.value = games.where((game) {
      bool matchesSport =
          game.sport.toLowerCase() == selectedSportName.toLowerCase();
      bool matchesSearch = game.booking.venue.venueName!
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase());
      return matchesSport && matchesSearch;
    }).toList();
  }

  void updateLocation(String newLocation) {
    location.value = newLocation;
  }

  void selectSport(int index) {
    selectedSport.value = index;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    filterVenues();
  }

  Future<void> getLiveLocation() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'Location services are disabled.';
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied.';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw 'Location permissions are permanently denied.';
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      Placemark place = placemarks[0];

      location.value =
          "${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
    } catch (e) {
      location.value = "Location not found";
      print('Error: $e');
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
