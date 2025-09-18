import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/models/user_model.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';
import 'package:sporty_app/utils/app_colors.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}
UserModel? _userData;

  

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  void initState() {
    super.initState();
    getUserData();
  }
  final PreferencesService prefs = PreferencesService();

  Future<void> getUserData() async {
    try {
      UserModel? user = await prefs.getUserModel();
      if (user != null && mounted) {
        setState(() {
          _userData = user;
        });
        log("User savedVenues length: ${_userData!.savedVenues?.length ?? 0}");
      }
    } catch (e) {
      log('Error fetching user data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: kWhiteColor,
      width: getWidth(250),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(80), bottomRight: Radius.circular(80))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfileHeader(),
          SizedBox(height: getHeight(120)),
          _buildListTile(
            title: 'About Us',
            icon: kAboutUsIcon,
            onTap: () {},
          ),
          const Divider(
            thickness: 1,
            color: kGreyShade5Color,
            height: 0,
          ),
          _buildListTile(
            title: 'Logout',
            icon: kLogoutIcon,
            onTap: () {
              PreferencesService prefs = PreferencesService();
              prefs.clearUserData();
              Get.offAllNamed(kLoginScreenRoute);
            },
          ),
          const Divider(
            thickness: 1,
            color: kGreyShade5Color,
            height: 0,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: getHeight(40), horizontal: getWidth(17)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Row(
              children: [
                Icon(Icons.arrow_back_ios, color: kBlackTextColor, size: 16.sp),
                Text(
                  'Back',
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 16.sp),
                ),
              ],
            ),
          ),
          SizedBox(height: getHeight(28)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(kProfileAvatar),
                radius: 35,
              ),
              SizedBox(height: getHeight(10)),
              Text(
                _userData!.name ?? "Unknown",
                style: AppStyles.blackTextStyle().copyWith(fontSize: 18.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildListTile(
      {required String title,
      required String icon,
      required VoidCallback onTap}) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: getWidth(17)),
      leading: Image.asset(
        icon,
        height: getHeight(16),
        width: getWidth(16),
      ),
      title: Text(
        title,
        style: AppStyles.blackTextStyle(),
      ),
      onTap: onTap,
    );
  }
}
