import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_radiobutton.dart';
import 'package:sporty_app/custom_widgets/venue_card.dart';
import 'package:sporty_app/models/sports_model.dart';
import 'package:sporty_app/screens/Player/create_game/controller/create_game_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_styles.dart';

class CreateGameScreen extends StatelessWidget {
  final CreateGameController controller = Get.find();
  CreateGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Create Game'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(16), vertical: getHeight(23)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => _buildOption(
                    context,
                    title: 'Sport',
                    icon: kGameIcon,
                    selectedValue: controller.selectedSports.isNotEmpty
                        ? controller.selectedSports
                            .map((sport) => sport.name)
                            .join(' / ')
                        : null,
                    onTap: () {
                      _showSportsBottomSheet(context);
                    },
                  )),
              Obx(() => _buildOption(
                    context,
                    title: 'Venue',
                    icon: kVenueIcon,
                    selectedValue: controller.selectedVenue.value.isNotEmpty
                        ? controller.selectedVenue.value
                        : null,
                    onTap: () {
                      _showVenueDialog(context);
                    },
                  )),
              Obx(() => _buildOption(
                    context,
                    title: 'Date / Time',
                    icon: kCalendarIcon,
                    selectedValue: controller.formattedDate.isNotEmpty &&
                            controller.formattedTime.isNotEmpty
                        ? '${controller.formattedDate.value} at ${controller.formattedTime.value}'
                        : null,
                    onTap: () {
                      _showDateTimePicker(context);
                    },
                  )),
              Obx(() => _buildOption(
                    context,
                    title: 'Game Type',
                    icon: kVenueIcon,
                    selectedValue: controller.selectedGameType.value.isNotEmpty
                        ? controller.selectedGameType.value
                        : null,
                    onTap: () {
                      _showGameTypeDialog(context);
                    },
                  )),
              Obx(() => _buildOption(
                    context,
                    title: 'Player Skills',
                    icon: kSkillsIcon,
                    selectedValue:
                        controller.selectedPlayerSkill.value.isNotEmpty
                            ? controller.selectedPlayerSkill.value
                            : null,
                    onTap: () {
                      _showPlayerSkillsDialog(context);
                    },
                  )),
              _buildAdditionalDescription(),
              SizedBox(height: getHeight(15)),
              _buildAvailabilityButton(),
              SizedBox(height: getHeight(15)),
              Center(
                child: Text(
                    'Game will be created automatically\nonce the owner confirm venue availability!',
                    textAlign: TextAlign.center,
                    style: AppStyles.greyTextStyle()),
              ),
              SizedBox(height: getHeight(20)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required String title,
    required String icon,
    required String? selectedValue,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: getHeight(84),
        margin: EdgeInsets.only(bottom: getHeight(15)),
        padding: EdgeInsets.only(bottom: getHeight(15)),
        decoration: const BoxDecoration(
          color: kWhiteColor,
          border: Border(bottom: BorderSide(color: kGreyShade1Color)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppStyles.blackTextStyle(),
            ),
            SizedBox(height: getHeight(25)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(22)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        icon,
                        height: getHeight(24),
                        width: getWidth(24),
                        color: kGreyColor,
                      ),
                      SizedBox(width: getWidth(15)),
                      SizedBox(
                        width: getWidth(200),
                        child: Text(
                          selectedValue ?? title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppStyles.greyTextStyle().copyWith(
                              color: selectedValue != null
                                  ? kBlackTextColor
                                  : kGreyColor),
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16.sp,
                    color: kGreyColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSportsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        height: getHeight(439),
        decoration: const BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.horizontal(
                left: Radius.circular(13), right: Radius.circular(14))),
        child: Column(
          children: [
            SizedBox(height: getHeight(16)),
            Text('Sports',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600)),
            SizedBox(height: getHeight(34)),
            Expanded(
              child: ListView.builder(
                itemCount: sportsList.length,
                itemBuilder: (context, index) {
                  return Obx(() => Column(
                        children: [
                          CustomRadioButton(
                            label: sportsList[index].name,
                            isSelected: controller.selectedSports
                                .contains(sportsList[index]),
                            onTap: () {
                              controller
                                  .toggleSportSelection(sportsList[index]);
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: getWidth(20),
                                vertical: getHeight(22)),
                            child: Divider(
                              color: kBlackShadeColor.withOpacity(0.2),
                              height: 0,
                            ),
                          ),
                        ],
                      ));
                },
              ),
            ),
            SizedBox(height: getHeight(30)),
            CustomButton(
              height: 58,
              width: 353,
              borderRadius: 16,
              textSize: 18,
              onTap: () {
                Navigator.pop(context);
              },
              title: 'Close',
            ),
            SizedBox(height: getHeight(16)),
          ],
        ),
      ),
    );
  }

  void _showVenueDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: getWidth(270),
          height: getHeight(600),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(15), vertical: getHeight(20)),
          decoration: const BoxDecoration(
            color: kWhiteColor,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Scroll Down To See All',
                    style: AppStyles.blackTextStyle().copyWith(
                        fontSize: 18.sp, fontWeight: FontWeight.w600)),
                SizedBox(height: getHeight(18)),
                Obx(
                  () => ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.venues.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: getWidth(10)),
                        child: InkWell(
                          onTap: () {
                            controller.selectedVenue.value =
                                controller.venues[index].venueName;
                            Get.back();
                          },
                          // child: VenueCard(
                          //   venue: controller.venues[index],
                          //   width: 343,
                          // ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showGameTypeDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: getWidth(315),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(15), vertical: getHeight(10)),
          decoration: const BoxDecoration(
            color: kWhiteColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Regular',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setGameType('Regular');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Tournament',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setGameType('Tournament');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPlayerSkillsDialog(BuildContext context) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: getWidth(315),
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(15), vertical: getHeight(10)),
          decoration: const BoxDecoration(
            color: kWhiteColor,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Beginner',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setPlayerSkill('Beginner');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Amateur',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setPlayerSkill('Amateur');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Intermediate',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setPlayerSkill('Intermediate');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Advanced',
                  style: AppStyles.greyTextStyle()
                      .copyWith(color: kGreyShadeColor),
                ),
                onTap: () {
                  controller.setPlayerSkill('Advanced');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDateTimePicker(BuildContext context) async {
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );

    if (selectedDate != null) {
      TimeOfDay? selectedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (selectedTime != null) {
        DateTime combinedDateTime = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          selectedTime.hour,
          selectedTime.minute,
        );
        controller.updateDateTime(combinedDateTime);
      }
    }
  }

  Widget _buildAdditionalDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Additional Description',
          style: AppStyles.blackTextStyle(),
        ),
        SizedBox(height: getHeight(8)),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: getWidth(16), vertical: getHeight(12)),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: kGreyShade1Color),
          ),
          child: TextField(
            maxLines: 4,
            controller: controller.detailsController,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Add any details related to game',
              hintStyle: AppStyles.greyTextStyle(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilityButton() {
    return Center(
        child: CustomButton(
      title: 'Venue Availability',
      onTap: () {
        controller.submit();
      },
    ));
  }
}
