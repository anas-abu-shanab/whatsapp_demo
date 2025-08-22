import 'package:flutter/material.dart';
import 'app_color.dart';
import 'managers/font_manager.dart';

TextStyle? textStyle() {
  return TextStyle(
      color: Colors.black,
      height: 1.5,
      fontFamily: FontConstants.fontFamily,
      fontSize: FontSize.s14);
}

TextStyle? fromTextStyle() {
  return TextStyle(
    color: AppColors.greyColor,
    fontSize: FontSize.s35,
  );
}

TextStyle? headLine2TextStyle() {
  return TextStyle(
    fontSize: FontSize.s40,
    color: Colors.black87
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? headLine3TextStyle() {
  return TextStyle(
    fontSize: FontSize.s30,
    color: Colors.black87
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? normalTextStyle() {
  return TextStyle(
      fontSize: FontSize.s26,
      fontWeight: FontWeight.w500,
      color: AppColors.greyColor600,
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? hintTextStyle() {
  return TextStyle(
    fontSize: FontSize.s32,
    color: AppColors.greyColor600,
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? textFieldStyle() {
  return TextStyle(
    fontSize: FontSize.s35,
    color: AppColors.blackColor,
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? appBarTitleStyle() {
  return TextStyle(
    fontSize: FontSize.s40,
    color: AppColors.blackColor.withOpacity(0.75),
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? contactNameStyle() {
  return TextStyle(
    fontSize: FontSize.s30,
    color: AppColors.blackColor,
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? contactMessageStyle() {
  return TextStyle(
    fontSize: FontSize.s25,
    color: AppColors.greyColor600,
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? contactTimeStyle() {
  return TextStyle(
    fontSize: FontSize.s22,
    color: AppColors.greyColor600,
    // fontWeight: FontWeight.w600,
  );
}

TextStyle? logoutStyle() {
  return TextStyle(
    fontSize: FontSize.s25,
    color: AppColors.errorColor,
    // fontWeight: FontWeight.w600,
  );
}



