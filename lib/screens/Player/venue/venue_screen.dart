
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/custom_widgets/top_row.dart';
import 'package:sporty_app/custom_widgets/venue_card.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/screens/Player/venue/controller/venue_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class VenuesScreen extends StatelessWidget {
  final VenuesController controller = Get.find();

  VenuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTopRow(),
            SizedBox(height: getHeight(24)),
            _buildSearchField(),
            SizedBox(height: getHeight(6)),
            SizedBox(
              height: getHeight(44),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                      onTap: () {
                        Get.toNamed(kFavoritesScreenRoute);
                      },
                      child:
                          Text('FAVORITES', style: AppStyles.greyTextStyle())),
                  SizedBox(width: getWidth(84)),
                  InkWell(
                      onTap: () {
                        Get.toNamed(kBookingHistoryScreenRoute);
                      },
                      child: Text('BOOKING HISTORY',
                          style: AppStyles.greyTextStyle())),
                ],
              ),
            ),
            SizedBox(height: getHeight(6)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Text(
                'Popular Arena',
                style: AppStyles.blackTextStyle().copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: getHeight(10)),
            _buildPopularVenues(),
            SizedBox(height: getHeight(30)),
            _buildCategoryTabs(),
            SizedBox(height: getHeight(30)),
            _buildSportsVenuesList(),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: CustomTextField(
        controller: TextEditingController(),
        hintText: "Search venue or location",
        textInputType: TextInputType.text,
        prefix: const Icon(Icons.search, color: kGreyColor),
        onChanged: (value) => controller.updateSearchQuery(value),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: getHeight(43),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(4)),
        scrollDirection: Axis.horizontal,
        itemCount: sportsList.length,
        itemBuilder: (context, index) {
          final sport = sportsList[index];

          return GestureDetector(
            onTap: () {
              controller.selectSport(index);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(4)),
              child: Obx(() {
                final isSelected = controller.selectedSport.value == index;
                return Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: getWidth(9), vertical: getHeight(8)),
                  decoration: BoxDecoration(
                      color: isSelected ? kPrimaryColor : kWhiteColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color:
                              isSelected ? kPrimaryColor : kGreyShade1Color)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        sport.icon,
                        height: getHeight(15),
                        width: getWidth(15),
                        color: isSelected ? kWhiteColor : kGreyColor,
                      ),
                      SizedBox(width: getWidth(6)),
                      Text(
                        sport.name,
                        style: AppStyles.whiteTextStyle().copyWith(
                          color: isSelected ? kWhiteColor : kGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPopularVenues() {
  return Obx(() {
    if (controller.popularVenues.isEmpty) {
      return SizedBox(
        height: getHeight(287),
        child: Center(
          child: Text(
            "No popular venues found",
            style: AppStyles.greyTextStyle(),
          ),
        ),
      );
    }
    return SizedBox(
      height: getHeight(287),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(4)),
        scrollDirection: Axis.horizontal,
        itemCount: controller.popularVenues.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: getWidth(16)),
            child: VenueCard(
              venue: controller.popularVenues[index],
              onTap: () {
                Get.toNamed(kVenueBookingDetailScreenRoute,
                    arguments: controller.popularVenues[index]);
              },
            ),
          );
        },
      ),
    );
  });
}


  Widget _buildSportsVenuesList() {
    return Obx(
      () { 
        if (controller.filteredVenues.isEmpty) {
      return SizedBox(
        height: getHeight(287),
        child: Center(
          child: Text(
            "No venues found",
            style: AppStyles.greyTextStyle(),
          ),
        ),
      );
    }
        return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.filteredVenues.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: getWidth(10)),
            child: VenueCard(
              venue: controller.filteredVenues[index],
              width: 343,
              onTap: (){
                Get.toNamed(kVenueBookingDetailScreenRoute,
                    arguments: controller.filteredVenues[index]);
              },
            ),
          );
        },
      );}
    );
  }
}
