import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/venue_card.dart';
import 'package:sporty_app/screens/Player/booking_history/controller/booking_history_controller.dart';
import 'package:sporty_app/utils/app_styles.dart';

class BookingHistoryScreen extends StatelessWidget {
  final BookingHistoryController controller = Get.find();

  BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Booking History'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            children: [
              SizedBox(height: getHeight(49)),
              _buildBookedVenuesList(),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookedVenuesList() {
    return Obx(
      () => controller.bookedVenues.isEmpty
          ? const Center(
              child: Text('No history'),
            )
          : ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.bookedVenues.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: getWidth(10)),
                  child: VenueCard(
                    venue: controller.bookedVenues[index],
                    width: 343,
                  ),
                );
              },
            ),
    );
  }
}
