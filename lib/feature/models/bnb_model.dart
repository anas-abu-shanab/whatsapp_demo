import 'package:flutter/material.dart';

class BNBModel {
  final String title;
  final IconData selectedIcon;
  final IconData unSelectedIcon;
  final Widget screen;

  BNBModel({
    required this.title,
    required this.screen,
    required this.selectedIcon,
    required this.unSelectedIcon,
  });
}
