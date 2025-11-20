import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:safesteps/utils/constants.dart';
import 'package:safesteps/utils/custom_text_theme.dart';

final colorScheme = ColorScheme.fromSeed(
  brightness: Brightness.light,
  seedColor: AppColor.kprimaryColor,
  surface: const Color.fromARGB(255, 255, 255, 255),
);

class MyThemeData {
  static ThemeData lightTheme = ThemeData(
      fontFamily: GoogleFonts.poppins().fontFamily,
      colorScheme: colorScheme,
      textTheme: CustomTextTheme.lightTextTheme,
      primaryColor: colorScheme.primary,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color.fromRGBO(247, 247, 249, 1),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.kprimaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        minimumSize: const Size(320, 56),
      )));

  static ThemeData darkTheme = ThemeData(
      fontFamily: GoogleFonts.lato().fontFamily,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      textTheme: CustomTextTheme.darkTextTheme,
      scaffoldBackgroundColor: const Color.fromARGB(255, 0, 0, 0),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
        foregroundColor: const Color.fromRGBO(25, 33, 38, 1),
        backgroundColor: AppColor.kprimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        minimumSize: const Size(360, 56),
      )));
}
