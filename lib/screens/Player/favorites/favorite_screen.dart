import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/venue_card.dart';
import 'package:sporty_app/screens/Player/favorites/controller/favorite_controller.dart';
import 'package:sporty_app/utils/app_styles.dart';

class FavoriteScreen extends StatelessWidget {
  final FavoriteController controller = Get.find();

  FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Favorite\'s'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: Column(
            children: [
              SizedBox(height: getHeight(49)),
              _buildFavoriteVenuesList(),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteVenuesList() {
    return Obx(
      () => controller.favoriteVenues.isEmpty
          ? const Center(
              child: Text('No favorites'),
            )
          : ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.favoriteVenues.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: getWidth(10)),
                  child: VenueCard(
                    venue: controller.favoriteVenues[index],
                    width: 343,
                  ),
                );
              },
            ),
    );
  }
}
