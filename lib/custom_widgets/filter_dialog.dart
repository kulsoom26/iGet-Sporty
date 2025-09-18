import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/screens/Player/my_sporties/controller/sporties_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

class FilterDialog extends StatelessWidget {
  final SportiesController controller = Get.find();

  FilterDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      contentPadding: EdgeInsets.symmetric(
          vertical: getHeight(20), horizontal: getWidth(20)),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Filter',
                style: AppStyles.blackTextStyle()
                    .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w600)),
            CustomButton(
              height: 36,
              width: 110,
              borderRadius: 16,
              color: kRedColor,
              title: 'Save',
              onTap: () {
                controller.applyFilter();
                Get.back();
              },
            )
          ],
        ),
        SizedBox(height: getHeight(40)),
        Text('Player Skills',
            style: AppStyles.primaryTextStyle().copyWith(fontSize: 16.sp)),
        Obx(() {
          return Slider(
            value: _getSliderValue(controller.skillLevel.value),
            min: 0,
            max: 3,
            divisions: 3,
            activeColor: kPrimaryColor,
            inactiveColor: kGreyColor,
            onChanged: (value) {
              controller.updateSkillLevel(_getSkillLevelLabel(value));
            },
          );
        }),
        Obx(() => Align(
              alignment: Alignment.centerRight,
              child: Text(
                controller.skillLevel.value,
                style: AppStyles.primaryTextStyle().copyWith(fontSize: 15.sp),
              ),
            )),
        SizedBox(height: getHeight(40)),
        _buildSortingOption('Recently added', controller),
        _buildSortingOption('Alphabetically', controller),
      ],
    );
  }

  double _getSliderValue(String skillLevel) {
    switch (skillLevel) {
      case 'Beginner':
        return 0;
      case 'Amateur':
        return 1;
      case 'Intermediate':
        return 2;
      case 'Advanced':
        return 3;
      default:
        return 2;
    }
  }

  String _getSkillLevelLabel(double value) {
    if (value == 0) {
      return 'Beginner';
    } else if (value == 1) {
      return 'Amateur';
    } else if (value == 2) {
      return 'Intermediate';
    } else {
      return 'Advanced';
    }
  }

  Widget _buildSortingOption(String label, SportiesController controller) {
    return Obx(() => RadioListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            label,
            style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
          ),
          value: label,
          groupValue: controller.sortingType.value,
          activeColor: kPrimaryColor,
          onChanged: (value) {
            controller.updateSortingType(value.toString());
          },
        ));
  }
}
