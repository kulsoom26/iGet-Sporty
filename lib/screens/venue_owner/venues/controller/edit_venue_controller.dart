import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sporty_app/custom_widgets/custom_snackbar.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/screens/venue_owner/venues/controller/all_venues_controller.dart';
import 'package:sporty_app/services/venue_services.dart';

class EditVenueController extends GetxController {
  late Venue venue;
  var selectedLocation = ''.obs;
  var selectedSports = <String>[].obs;
  var venueImages = <String>[].obs;
  var facilities = <String>[].obs;
  var nameController = TextEditingController();
  var facilityController = TextEditingController();
  var priceController = TextEditingController();
  final picker = ImagePicker();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    venue = Get.arguments['venue'] as Venue;

    nameController.text = venue.venueName!;
    selectedLocation.value = venue.venueLocation!;
    selectedSports.assignAll(venue.sportsCategories!);
    venueImages.addAll(venue.venueImage!);
    facilities.addAll(venue.facilities!);
    priceController.text = venue.pricePerHour.toString();
  }

  Future<void> pickImages() async {
    final List<XFile> pickedFiles = await picker.pickMultiImage();

    if (pickedFiles != null && pickedFiles.isNotEmpty) {
      venueImages.addAll(pickedFiles.map((file) => file.path).toList());
    }
  }

  void removeVenueImage(int index) {
    venueImages.removeAt(index);
  }

  void toggleSportSelection(SportsModel sport) {
    if (selectedSports.contains(sport.name)) {
      selectedSports.remove(sport.name);
    } else {
      selectedSports.add(sport.name);
    }
  }

  void removeFacility(int index) {
    facilities.removeAt(index);
  }

  void addFacility() {
    facilities.add(facilityController.text);
    facilityController.clear();
  }

  Future<void> updateVenue() async {
    if (nameController.text.isEmpty ||
        selectedLocation.value.isEmpty ||
        facilities.isEmpty ||
        venueImages.isEmpty ||
        selectedSports.isEmpty) {
      showCustomSnackbar(
        "Error",
        "Please fill all fields and upload images",
      );
    } else {
      try {
        isLoading(true);
        List<String> imageUrls = [];
        // for (var image in venueImages) {
        //   String imageUrl =
        //       await HttpServiceManager.uploadImage(File(image));
        //   if (imageUrl.isNotEmpty) {
        //     imageUrls.add(imageUrl);
        //   } else {
        //     _handleError("Failed to upload image");
        //     throw Exception("Failed to upload image");
        //   }
        // }
        Map<String, dynamic> response = await VenueServices.updateVenue({
          "name": nameController.text,
          "location": selectedLocation.value,
          "sports": selectedSports,
          "facilities": facilities,
          "images": [
            "https://i.imghippo.com/files/cwy9045zZQ.png",
            "https://i.imghippo.com/files/wO3669qs.png"
          ],
          "pricePerHour": double.parse(priceController.text)
        }, venue.id!);

        if (response['success'] == true &&
            response['data']['status'] == "success") {
          final AllVenuesController controller = Get.find();
          Get.back();
          controller.getAllVenues();
          showCustomSnackbar(
            "Success",
            response['data']['message'],
            backgroundColor: Colors.green,
          );
        } else {
          _handleError(response['data']['message'] ?? 'Something went wrong');
        }
        // } else {
        //   _handleError('Failed to upload image');
        // }
      } catch (e) {
        print(e.toString());
        _handleError('Failed to update venue. Please try again.');
      } finally {
        isLoading(false);
      }
    }
  }

  void _handleError(String message) {
    showCustomSnackbar("Error", message);
  }
}
