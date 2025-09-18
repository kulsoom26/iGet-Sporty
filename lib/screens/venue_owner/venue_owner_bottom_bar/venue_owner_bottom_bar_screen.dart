import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/drawer_widget.dart';
import 'package:sporty_app/screens/Player/groups/all_groups_screen.dart';
import 'package:sporty_app/screens/venue_owner/venue_owner_home/venue_owner_home_screen.dart';
import 'package:sporty_app/screens/venue_owner/venues/all_venues_screen.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import '../../../utils/app_styles.dart';

class VenueOwnerBottomBarScreen extends StatefulWidget {
  const VenueOwnerBottomBarScreen({super.key});

  @override
  _VenueOwnerBottomBarScreenState createState() =>
      _VenueOwnerBottomBarScreenState();
}

class _VenueOwnerBottomBarScreenState extends State<VenueOwnerBottomBarScreen> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _tabs = [
    {
      'label': 'Home',
      'selected': kHomeFilledIcon,
      'unselected': kHomeIcon,
    },
    {
      'label': 'Venue',
      'selected': kVenueFilledIcon,
      'unselected': kVenueIcon,
    },
    {
      'label': 'Chats',
      'selected': kSettingFilledIcon,
      'unselected': kSettingIcon,
    },
    {
      'label': 'Profile',
      'selected': kPersonIcon,
      'unselected': kPersonIcon,
    }
  ];

  final pages = [
    VenueOwnerHomeScreen(),
    AllVenuesScreen(),
    AllGroupsScreen(
      isOwner: true,
    ),
    Container(),
  ];

  void _onItemTapped(int index) {
    if (index == 3) {
      Get.toNamed(kVenueOwnerProfileScreenRoute, arguments: true);
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],
      drawer: const CustomDrawer(),
      bottomNavigationBar: BottomAppBar(
        color: kPrimaryColor,
        padding: EdgeInsetsDirectional.zero,
        elevation: 0,
        child: Container(
          height: getHeight(65),
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: getWidth(27)),
          decoration: BoxDecoration(
              color: kPrimaryColor, borderRadius: BorderRadius.circular(0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _tabs.asMap().entries.map((entry) {
              int idx = entry.key;
              String selectedImage = entry.value['selected']!;
              String unselectedImage = entry.value['unselected']!;
              String label = entry.value['label']!;

              return GestureDetector(
                onTap: () => _onItemTapped(idx),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      _selectedIndex == idx ? selectedImage : unselectedImage,
                      height: getHeight(24),
                      width: getWidth(24),
                    ),
                    SizedBox(height: getHeight(4)),
                    Text(
                      label,
                      style: AppStyles.whiteTextStyle().copyWith(
                          fontSize: 13.sp,
                          color: _selectedIndex == idx
                              ? kWhiteColor
                              : kWhiteColor.withOpacity(0.5),
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
