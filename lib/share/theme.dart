import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';

var themeData = ThemeData(
  primaryColor: const Color(0xFFF1BF68),
  splashColor: AppColors.white.withOpacity(0.08),
  highlightColor: AppColors.white.withOpacity(0.08),
  /*appBarTheme: const AppBarTheme(
    backgroundColor: Colors.black,
    // elevation: 0,
    // brightness: Brightness.dark,
    elevation: 0.0,

    systemOverlayStyle: SystemUiOverlayStyle.light, // 2
  ),*/
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.scaffoldBackground,
    elevation: 0,
    surfaceTintColor: Colors.transparent, // <-- Prevents overlay effect
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColors.white,
  ),
  scaffoldBackgroundColor: const Color(0xFF0A0A0D),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: const Color(0xFF0A0A0D),
      backgroundColor: const Color(0xFFF1BF68),
      elevation: 0,
      disabledForegroundColor: AppColors.grey97.withOpacity(0.38),
      disabledBackgroundColor: AppColors.grey97.withOpacity(0.12),
      minimumSize: const Size(double.infinity, 44),
      textStyle: const TextStyle(
        fontSize: 17.0,
        height: 1.294,
        fontWeight: FontWeight.w600,
        color: Color(0xFF0A0A0D),
        letterSpacing: -0.41,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    errorBorder: _errorBorder(),
    focusedErrorBorder: _errorBorder(),
    errorStyle: const TextStyle(
      fontWeight: FontWeight.w500,
      color: Colors.red,
      fontSize: 14.0,
    ),
    filled: true,
    fillColor: const Color(0xFF262626),
    contentPadding: const EdgeInsets.only(left: 0.0, bottom: 8.0, top: 8.0),
    hintStyle: const TextStyle(
      fontSize: 17.0,
      fontWeight: FontWeight.normal,
      color: Color(0xFF999999),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: BorderSide.none,
    ),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontFamily: 'Montserrat',
      fontSize: 24.0,
      height: 1.219,
      fontWeight: FontWeight.w700,
      color: Colors.white,
      letterSpacing: 0.36,
    ),
    displayMedium: TextStyle(
      fontSize: 20.0,
      height: 1.2,
      fontWeight: FontWeight.w600,
      color: Colors.white,
      letterSpacing: -0.38,
    ),
    displaySmall: TextStyle(
      fontSize: 17.0,
      height: 1.294,
      fontWeight: FontWeight.w500,
      color: Colors.white,
      letterSpacing: -0.41,
    ),
    bodyLarge: TextStyle(
      fontSize: 17.0,
      height: 1.235,
      fontWeight: FontWeight.w400,
      color: Color(0xFFC4C4C4),
      letterSpacing: -0.32,
    ),
    //This is the text style for the text widget without any special styling.
    bodyMedium: TextStyle(
      fontSize: 16.0,
      height: 1.25,
      fontWeight: FontWeight.w400,
      color: Color(0xFFC4C4C4),
      letterSpacing: -0.31,
    ),
    titleMedium: TextStyle(
      fontSize: 15.0,
      fontWeight: FontWeight.w400,
      color: Color(0xFFC4C4C4),
    ),
  ),
);

OutlineInputBorder _errorBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.0),
    borderSide: const BorderSide(
      color: AppColors.redF0,
    ),
  );
}
