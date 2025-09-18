import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/screens/Player/map/controller/map_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';

class MapScreen extends StatelessWidget {
  final MapController mapController = Get.put(MapController());

  MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Select Location'),
      body: Obx(() {
        if (mapController.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(
            color: kPrimaryColor,
          ));
        }

        return GoogleMap(
          initialCameraPosition: CameraPosition(
            target: mapController.currentLocation.value,
            zoom: 14.0,
          ),
          onMapCreated: mapController.onMapCreated,
          onTap: (LatLng location) {
            mapController.selectLocation(location);
          },
          markers: {
            Marker(
              markerId: const MarkerId('selected-location'),
              position: mapController.selectedLocation.value,
            ),
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        onPressed: () async {
          String address = await mapController
              .getAddressFromLatLng(mapController.selectedLocation.value);
          Get.back(result: address);
        },
        child: const Icon(
          Icons.check,
          color: kWhiteColor,
        ),
      ),
    );
  }
}
