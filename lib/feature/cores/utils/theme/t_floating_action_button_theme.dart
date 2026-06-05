import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';
class TFloatingActionButtonTheme {
  TFloatingActionButtonTheme._();
  static FloatingActionButtonThemeData lightFloatingActionButtonTheme =
      FloatingActionButtonThemeData(
        elevation: 4,
        iconSize: 48,
        backgroundColor: TBrandColor.primary600,
        foregroundColor: Colors.white,
        shape: CircleBorder(side: BorderSide.none),
      );
}
