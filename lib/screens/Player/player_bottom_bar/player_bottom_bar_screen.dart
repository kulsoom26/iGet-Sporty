import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/custom_widgets/drawer_widget.dart';
import 'package:sporty_app/screens/Player/home/player_home_screen.dart';
import 'package:sporty_app/screens/Player/play/play_screen.dart';
import 'package:sporty_app/screens/Player/venue/venue_screen.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import '../../../utils/app_styles.dart';

class PlayerBottomBarScreen extends StatefulWidget {
  const PlayerBottomBarScreen({super.key});

  @override
  _PlayerBottomBarScreenState createState() => _PlayerBottomBarScreenState();
}

class _PlayerBottomBarScreenState extends State<PlayerBottomBarScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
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
      'label': 'Tournament',
      'selected': kTournamentFilledIcon,
      'unselected': kTournamentIcon,
    },
    {
      'label': 'Play',
      'selected': kPlayFilledIcon,
      'unselected': kPlayIcon,
    },
    {
      'label': 'More',
      'selected': kMoreIcon,
      'unselected': kMoreIcon,
    }
  ];

  final pages = [
    PlayerHomeScreen(),
    VenuesScreen(),
    PlayScreen(
      isTournament: true,
    ),
    PlayScreen(),
    Container(),
  ];

  void _onItemTapped(int index) {
    if (index == 4) {
      _scaffoldKey.currentState!.openDrawer();
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      body: pages[_selectedIndex],
      drawer: const CustomDrawer(),
      bottomNavigationBar: BottomAppBar(
        color: kPrimaryColor,
        padding: EdgeInsetsDirectional.zero,
        elevation: 0,
        child: Container(
          height: getHeight(65),
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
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
