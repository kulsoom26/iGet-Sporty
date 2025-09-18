import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/screens/Player/community_home/community_home_screen.dart';
import 'package:sporty_app/screens/Player/groups/all_groups_screen.dart';
import 'package:sporty_app/screens/Player/my_sporties/my_sporties_Screen.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import '../../../utils/app_styles.dart';

class CommunityBottomBarScreen extends StatefulWidget {
  const CommunityBottomBarScreen({super.key});

  @override
  _CommunityBottomBarScreenState createState() =>
      _CommunityBottomBarScreenState();
}

class _CommunityBottomBarScreenState extends State<CommunityBottomBarScreen> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _tabs = [
    {
      'label': 'Home',
      'selected': kHomeFilledIcon,
      'unselected': kHomeIcon,
    },
    {
      'label': 'Groups',
      'selected': kGroupFilledIcon,
      'unselected': kGroupIcon,
    },
    {
      'label': 'mySporties',
      'selected': kSportiesFilledIcon,
      'unselected': kSportiesIcon,
    }
  ];

  final pages = [
    const CommunityHomeScreen(),
    AllGroupsScreen(),
    MySportiesScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomAppBar(
        color: kPrimaryColor,
        padding: EdgeInsetsDirectional.zero,
        elevation: 0,
        child: Container(
          height: getHeight(70),
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: getWidth(50)),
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
