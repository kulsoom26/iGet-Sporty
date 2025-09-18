import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sporty_app/utils/app_colors.dart';
import 'package:sporty_app/utils/app_styles.dart';

AppBar customAppBar({required String title}) {
  return AppBar(
    centerTitle: true,
    surfaceTintColor: kWhiteColor,
    backgroundColor: kWhiteColor,
    title: Text(title,
        style: AppStyles.blackTextStyle()
            .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w600)),
    leading: InkWell(
        onTap: () {
          Get.back();
        },
        child: const Icon(
          Icons.arrow_back,
          color: kBlackTextColor,
        )),
  );
}
