import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TBottomNavigationBarTheme {
  TBottomNavigationBarTheme._();
  static const BottomNavigationBarThemeData lightBottomNavigationBar =
      BottomNavigationBarThemeData(
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        backgroundColor: TBrandColor.primary600,
        selectedItemColor: Colors.white,
        unselectedItemColor: TBrandColor.primary200,
      );
}
