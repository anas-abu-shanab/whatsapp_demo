import 'package:flutter/material.dart';

import '../app_color.dart';
import '../app_dimen.dart';
import 'font_manager.dart';

ThemeData getApplicationTheme(BuildContext context, {bool isDark = false}) {
  return ThemeData(
    fontFamily: FontConstants.fontFamily,

    colorScheme: isDark
        ? const ColorScheme.dark(
      primary: AppColors.primaryColor,
      secondary: AppColors.secondaryColor,
      surface: AppColors.darkBackground,
      background: AppColors.darkBackground,
      onPrimary: AppColors.whiteColor,
      onSecondary: AppColors.whiteColor,
      onSurface: AppColors.darkTextColor,
      onBackground: AppColors.darkTextColor,
    )
        : const ColorScheme.light(
      primary: AppColors.primaryColor,
      secondary: AppColors.secondaryColor,
      surface: AppColors.lightBackground,
      background: AppColors.lightBackground,
      onPrimary: AppColors.whiteColor,
      onSecondary: AppColors.blackColor,
      onSurface: AppColors.lightTextColor,
      onBackground: AppColors.lightTextColor,
    ),


    primaryColor: AppColors.primaryColor,
    disabledColor: AppColors.hintTextColor,
    scaffoldBackgroundColor:
    isDark ? AppColors.darkBackground : AppColors.lightBackground,


    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    }),


    sliderTheme: SliderTheme.of(context).copyWith(
      activeTrackColor: AppColors.secondaryColor,
      inactiveTrackColor: AppColors.dividerColor,
      thumbShape: SliderComponentShape.noThumb,
      trackShape: CustomTrackShape(),
    ),


    indicatorColor: AppColors.primaryColor,


    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.secondaryColor,
      foregroundColor: AppColors.whiteColor,
      extendedPadding: EdgeInsets.only(
        left: AppDimen.w200,
      ),
    ),


    appBarTheme: AppBarTheme(
      backgroundColor:
      isDark ? AppColors.darkBackground : AppColors.primaryColor,
      foregroundColor: AppColors.whiteColor,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.whiteColor),
      titleTextStyle: const TextStyle(
        fontFamily: FontConstants.fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.whiteColor,
      ),
    ),

  );
}

class CustomTrackShape extends RoundedRectSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
