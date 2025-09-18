import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sporty_app/utils/app_colors.dart';

ThemeData buildTheme(brightness) {
  var baseTheme = ThemeData(brightness: brightness);

  return baseTheme.copyWith(
    textTheme: GoogleFonts.urbanistTextTheme(baseTheme.textTheme),
    scaffoldBackgroundColor: kWhiteColor,
    appBarTheme: const AppBarTheme(backgroundColor: kWhiteColor),
    colorScheme: ThemeData().colorScheme.copyWith(primary: kPrimaryColor),
  );
}
