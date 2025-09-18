import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:sporty_app/utils/app_strings.dart';

import '../../home/controller/player_home_controller.dart';

class EnableLocationController extends GetxController {
  final PlayerHomeController homeController = Get.find();
  var isLoading = false.obs;

  Future<String> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return "Location services are disabled.";
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return "Location permissions are denied.";
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return "Location permissions are permanently denied.";
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    Placemark place = placemarks[0];
    String address = "${place.locality}, ${place.postalCode}, ${place.country}";

    return address;
  }

  void getLocation() async {
    isLoading.value = true;
    String location = await getCurrentLocation();
    homeController.updateLocation(location);
    Future.delayed(const Duration(milliseconds: 100), () {
      Get.offAllNamed(kPlayerBottomBarScreenRoute);
    });
    isLoading.value = false;
  }
}
