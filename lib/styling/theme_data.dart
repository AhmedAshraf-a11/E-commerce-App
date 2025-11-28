import 'package:ecommerce_app/styling/app_colors.dart';
import 'package:ecommerce_app/styling/app_fonts.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_transitions/go_transitions.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        TargetPlatform.android: GoTransitions.slide.toRight.withFade,
        TargetPlatform.iOS: GoTransitions.slide.toRight.withFade,
        TargetPlatform.macOS: GoTransitions.slide.toRight.withFade,
      },
    ),
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.backgroundColor,
    fontFamily: AppFonts.mainFontName,
    textTheme: TextTheme(
      titleLarge: AppStyles.primaryHeadLineStyle,
      titleMedium: AppStyles.subtitleStyle,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppColors.primaryColor,
      disabledColor: AppColors.subtitleColor,
    ),
  );
}
