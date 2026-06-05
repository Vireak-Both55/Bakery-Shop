import 'package:flutter/material.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';

class TAppBarTheme {
  TAppBarTheme._();

  static AppBarThemeData lightAppBarTheme = AppBarThemeData(
    backgroundColor: TBrandColor.softWhite,
    elevation: 0,
    shadowColor: Colors.black.withOpacity(0.08),
    surfaceTintColor: Colors.transparent,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: TBrandColor.primary700,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  );
}
