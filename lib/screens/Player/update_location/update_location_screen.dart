import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/custom_widgets/custom_appBar.dart';
import 'package:sporty_app/custom_widgets/custom_button.dart';
import 'package:sporty_app/custom_widgets/custom_textfield.dart';
import 'package:sporty_app/screens/Player/home/controller/player_home_controller.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class UpdateLocationScreen extends StatefulWidget {
  const UpdateLocationScreen({super.key});

  @override
  State<UpdateLocationScreen> createState() => _UpdateLocationScreenState();
}

class _UpdateLocationScreenState extends State<UpdateLocationScreen> {
  final PlayerHomeController homeController = Get.find();
  late final TextEditingController locationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    locationController =
        TextEditingController(text: homeController.location.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: ''),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(21)),
            Text(
              'Location',
              style: AppStyles.blackTextStyle(),
            ),
            SizedBox(height: getHeight(12)),
            CustomTextField(
              height: 47,
              controller: locationController,
              hintText: 'Location',
              readOnly: true,
              onTap: () {
                Get.toNamed(kMapScreenRoute)?.then((selectedLocation) {
                  if (selectedLocation != null) {
                    locationController.text = selectedLocation;
                  }
                });
              },
            ),
            SizedBox(height: getHeight(21)),
            GestureDetector(
              onTap: () {
                homeController.getLiveLocation();
                Navigator.pop(context);
              },
              child: Row(
                children: [
                  Image.asset(kLocationCircleIcon,
                      height: getHeight(24), width: getWidth(24)),
                  SizedBox(width: getWidth(10)),
                  Text(
                    'Live Location',
                    style: AppStyles.blackTextStyle()
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Spacer(),
            CustomButton(
              title: 'Update',
              onTap: () {
                if (locationController.text.isNotEmpty) {
                  homeController.updateLocation(locationController.text);
                  Get.back();
                }
              },
              color: kPrimaryColor,
              height: 56,
              width: 330,
            ),
            SizedBox(height: getHeight(20)),
          ],
        ),
      ),
    );
  }
}
