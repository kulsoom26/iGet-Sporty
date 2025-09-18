import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sporty_app/services/shared_prefererences.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_images.dart';
import 'package:sporty_app/utils/app_strings.dart';
import 'package:sporty_app/utils/app_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _containerAnimation;
  late Animation<double> _containerWidthAnimation;
  final PreferencesService prefs = PreferencesService();
  late bool isLogin;
  late String userType;

  getUserLoginAndType() async {
    isLogin = await prefs.getUserLogin();
    userType = await prefs.getUserType();
  }

  @override
  void initState() {
    super.initState();
    getUserLoginAndType();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.0),
      end: const Offset(-0.3, 0.0),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _containerAnimation = Tween<double>(
      begin: getWidth(7),
      end: 0.0,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _containerWidthAnimation = Tween<double>(
      begin: getWidth(142),
      end: getWidth(80),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Future.delayed(const Duration(seconds: 1), () {
      _controller.forward();

      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          isLogin
              ? isLogin && userType == "Player"
                  ? Get.offAndToNamed(kPlayerBottomBarScreenRoute)
                  : Get.offAndToNamed(kVenueOwnerBottomBarScreenRoute)
              : Get.offAndToNamed(kOnBoardingScreenRoute);
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: SlideTransition(
              position: _slideAnimation,
              child: Image.asset(
                kLogo,
                width: getWidth(246),
                height: getHeight(120),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _containerAnimation,
            builder: (context, child) {
              return Positioned(
                top: getHeight(344),
                right: _containerAnimation.value,
                child: AnimatedBuilder(
                    animation: _containerWidthAnimation,
                    builder: (context, child) {
                      return Container(
                        height: getHeight(125),
                        width: _containerWidthAnimation.value,
                        color: kWhiteColor,
                      );
                    }),
              );
            },
          ),
        ],
      ),
    );
  }
}
