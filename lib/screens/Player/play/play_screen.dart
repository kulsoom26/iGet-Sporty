import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/top_row.dart';
import 'package:sporty_app/custom_widgets/venue_detail_card.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/models/venue_model.dart';
import 'package:sporty_app/screens/Player/play/controller/play_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class PlayScreen extends StatelessWidget {
  final bool isTournament;
  final PlayController controller = Get.find();

  PlayScreen({super.key, this.isTournament = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTopRow(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Column(
                children: [
                  SizedBox(height: getHeight(20)),
                  _buildMainTabBar(),
                  SizedBox(height: getHeight(20)),
                  Obx(() => controller.selectedMainTab.value == 'Scheduled'
                      ? _buildGameStatusTabs()
                      : const SizedBox.shrink()),
                  Obx(() => controller.selectedMainTab.value == 'Other Sports'
                      ? SizedBox(
                          height: getHeight(43),
                          child: ListView.builder(
                            padding:
                                EdgeInsets.symmetric(vertical: getHeight(4)),
                            scrollDirection: Axis.horizontal,
                            itemCount: sportsList.length,
                            itemBuilder: (context, index) {
                              final sport = sportsList[index];

                              return GestureDetector(
                                onTap: () {
                                  controller.selectSport(index);
                                  controller.filterVenues();
                                },
                                child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: getWidth(4)),
                                    child: Obx(() {
                                      final isSelected =
                                          controller.selectedSport.value ==
                                              index;
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: getWidth(9),
                                            vertical: getHeight(8)),
                                        decoration: BoxDecoration(
                                            color: isSelected
                                                ? kPrimaryColor
                                                : kWhiteColor,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: isSelected
                                                    ? kPrimaryColor
                                                    : kGreyShade1Color)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              sport.icon,
                                              height: getHeight(15),
                                              width: getWidth(15),
                                              color: isSelected
                                                  ? kWhiteColor
                                                  : kGreyColor,
                                            ),
                                            SizedBox(width: getWidth(6)),
                                            Text(
                                              sport.name,
                                              style: AppStyles.whiteTextStyle()
                                                  .copyWith(
                                                color: isSelected
                                                    ? kWhiteColor
                                                    : kGreyColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    })),
                              );
                            },
                          ),
                        )
                      : const SizedBox.shrink()),
                  Obx(() => controller.selectedMainTab.value == 'Other Sports'
                      ? SizedBox(height: getHeight(35))
                      : const SizedBox.shrink()),
                  Obx(() => controller.selectedMainTab.value == 'My Sports' ||
                          controller.selectedMainTab.value == 'Other Sports'
                      ? _buildActionButtonRow(context)
                      : const SizedBox.shrink()),
                  Obx(() {
                    if (controller.filteredVenues.isEmpty) {
                      return Center(
                        child: Container(
                          height: getHeight(197),
                          margin: EdgeInsets.only(top: getHeight(38)),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: kGreyShade1Color)),
                          child: Center(
                            child: Text("No Match Found!",
                                style: AppStyles.greyTextStyle()),
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: controller.filteredVenues.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        VenueModel venue = controller.filteredVenues[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: getHeight(10)),
                          child: InkWell(
                            onTap: () {
                              Get.toNamed(kGameDetailScreenRoute,
                                  arguments: venue);
                            },
                            child: VenueDetailCard(
                              venue: venue,
                              isFromPlay: true,
                              tabValue: controller.selectedMainTab.value,
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: getHeight(40)),
            isTournament
                ? Align(
                    alignment: Alignment.bottomCenter,
                    child: Center(
                      child: CustomButton(
                        height: 36,
                        width: 171,
                        color: kRedColor,
                        borderRadius: 7,
                        title: '+ Create Tournament',
                        onTap: () {
                          Get.toNamed(kCreateGameScreenRoute);
                        },
                      ),
                    ),
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  Widget _buildMainTabBar() {
    return Container(
      height: getHeight(38),
      width: getWidth(343),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: kGreyShade1Color)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildMainTabButton('Scheduled', 'Scheduled'),
          _buildMainTabButton('My Sports', 'My Sports'),
          _buildMainTabButton('Other Sports', 'Other Sports'),
        ],
      ),
    );
  }

  Widget _buildMainTabButton(String title, String status) {
    return Obx(() {
      return GestureDetector(
        onTap: () => controller.changeMainTab(status),
        child: Container(
          height: getHeight(38),
          padding: EdgeInsets.symmetric(horizontal: getWidth(15)),
          decoration: BoxDecoration(
            color: controller.selectedMainTab.value == status
                ? kPrimaryColor
                : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Text(
              title,
              style: AppStyles.whiteTextStyle().copyWith(
                  fontSize: 15.sp,
                  fontWeight: controller.selectedMainTab.value == status
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: controller.selectedMainTab.value == status
                      ? kWhiteColor
                      : kGreyColor),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildGameStatusTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildStatusButton('Ongoing', 'Ongoing'),
        SizedBox(width: getWidth(6)),
        _buildStatusButton('Upcoming', 'Upcoming'),
        SizedBox(width: getWidth(6)),
        _buildStatusButton('Played', 'Played'),
      ],
    );
  }

  Widget _buildStatusButton(String title, String status) {
    return Obx(() {
      return GestureDetector(
        onTap: () => controller.changeStatusTab(status),
        child: Container(
          padding: EdgeInsets.symmetric(
              vertical: getHeight(8), horizontal: getWidth(15)),
          decoration: BoxDecoration(
            color: controller.selectedStatusTab.value == status
                ? kPrimaryColor
                : kWhiteColor,
            border: Border.all(color: kPrimaryColor),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            title,
            style: AppStyles.whiteTextStyle().copyWith(
                fontSize: 15.sp,
                fontWeight: controller.selectedStatusTab.value == status
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: controller.selectedStatusTab.value == status
                    ? kWhiteColor
                    : kGreyColor),
          ),
        ),
      );
    });
  }

  Widget _buildActionButtonRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            Get.toNamed(kCreateGameScreenRoute);
          },
          child: Container(
            padding: EdgeInsets.symmetric(
                vertical: getHeight(9), horizontal: getWidth(9)),
            decoration: BoxDecoration(
              color: kWhiteColor,
              border: Border.all(color: kGreyShade1Color),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              children: [
                Image.asset(kCreateIcon,
                    height: getHeight(20), width: getWidth(20)),
                SizedBox(width: getWidth(6)),
                Text(
                  'Create Game',
                  style: AppStyles.greyTextStyle(),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
            onTap: () => _showFilterDialog(context),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: kPrimaryColor,
              child: Center(
                  child: Image.asset(
                kFilterIcon,
                height: getHeight(24),
                width: getWidth(24),
              )),
            )),
        Column(
          children: [
            Text(
              'Availability',
              style: AppStyles.primaryTextStyle()
                  .copyWith(fontSize: 15.sp, fontWeight: FontWeight.w700),
            ),
            Obx(() => Switch(
                  value: controller.available.value,
                  activeColor: kWhiteColor,
                  activeTrackColor: kPrimaryColor,
                  inactiveThumbColor: kWhiteColor,
                  inactiveTrackColor: kGreyShade6Color.withOpacity(0.16),
                  trackOutlineColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onChanged: (value) {
                    controller.available.value = !controller.available.value;
                  },
                )),
          ],
        ),
      ],
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: getWidth(16), vertical: getHeight(24)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Expertise Level',
                    style:
                        AppStyles.blackTextStyle().copyWith(fontSize: 14.sp)),
                SizedBox(height: getHeight(8)),
                Container(
                  height: getHeight(38),
                  padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
                  decoration: BoxDecoration(
                      border: Border.all(color: kGreyShade1Color),
                      borderRadius: BorderRadius.circular(12)),
                  child: Obx(() => DropdownButton<String>(
                      isExpanded: true,
                      hint: const Text('Select'),
                      value: controller.selectedExpertiseLevel.value,
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: kGreyColor,
                      ),
                      items: controller.expertiseLevels.map((String level) {
                        return DropdownMenuItem<String>(
                          value: level,
                          child: Text(
                            level,
                            style: AppStyles.blackTextStyle()
                                .copyWith(fontSize: 14.sp),
                          ),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          controller.changeExpertiseLevel(newValue);

                          controller.filterVenues();
                          Navigator.pop(context);
                        }
                      },
                      underline: const SizedBox.shrink())),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
