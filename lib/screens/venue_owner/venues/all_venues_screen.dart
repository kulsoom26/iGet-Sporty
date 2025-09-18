import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/owner_venue_card.dart';
import 'package:sporty_app/custom_widgets/top_row.dart';
import 'package:sporty_app/screens/venue_owner/venues/controller/all_venues_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class AllVenuesScreen extends StatefulWidget {
  const AllVenuesScreen({super.key});

  @override
  State<AllVenuesScreen> createState() => _AllVenuesScreenState();
}

class _AllVenuesScreenState extends State<AllVenuesScreen> {
  final AllVenuesController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.getAllVenues();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildTopRow(isOwner: true),
          SizedBox(height: getHeight(32)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
            child: Text(
              'Active Arena',
              style: AppStyles.blackTextStyle().copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: getHeight(6)),
          _buildVenuesList(),
          SizedBox(height: getHeight(30)),
          Center(
            child: CustomButton(
              height: 36,
              width: 128,
              borderRadius: 7,
              color: kRedColor,
              title: '+ Add Venue',
              onTap: () {
                Get.toNamed(kAddVenueScreenRoute);
              },
            ),
          ),
          SizedBox(height: getHeight(20)),
        ],
      ),
    );
  }

  Widget _buildVenuesList() {
    return Obx(
      () => Expanded(
        child: controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(
                  color: kPrimaryColor,
                ),
              )
            : controller.venuesList.isEmpty
                ? const Center(
                    child: Text('No venues'),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(
                        horizontal: getWidth(25), vertical: getHeight(15)),
                    itemCount: controller.venuesList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: getWidth(10)),
                        child: OwnerVenueCard(
                          venue: controller.venuesList[index],
                          width: 325,
                          index: index,
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
