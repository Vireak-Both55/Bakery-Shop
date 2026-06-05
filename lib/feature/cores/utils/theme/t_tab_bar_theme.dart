import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TTabBarTheme {
  TTabBarTheme._();
  static final TabBarThemeData lightTabBarThemeData = TabBarThemeData(
    labelStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: TBrandColor.primary700,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: TBrandColor.primary300,
    ),
    indicator: UnderlineTabIndicator(
      borderSide: BorderSide(
        color: TBrandColor.primary600,
        width: 2,
      ),
    ),
    labelColor: TBrandColor.primary700,
    unselectedLabelColor: TBrandColor.primary300,
  );
}