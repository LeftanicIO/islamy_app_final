import 'package:flutter/material.dart';
import 'package:islamiapp/common/app_colors.dart';
import 'package:islamiapp/gen/fonts.gen.dart';

class AppTheme {
  static final ThemeData appTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.blackColor,
    fontFamily: FontFamily.jannah,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.goldColor,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.blackColor,
      foregroundColor: AppColors.goldColor,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.goldColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: FontFamily.jannah,
      ),
    ),
  );
}
