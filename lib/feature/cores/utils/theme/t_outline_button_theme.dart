import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TOutlineButtonTheme {
  TOutlineButtonTheme._();
  static OutlinedButtonThemeData lightOutlineButton = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      side: BorderSide(color: TBrandColor.primary700, style: BorderStyle.solid),
      iconColor: TBrandColor.primary700,
      foregroundColor: TBrandColor.primary700,
      textStyle: TextStyle(
        fontSize: 16,
        color: TBrandColor.primary700,
        fontWeight: FontWeight.w600,
      ),
      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 18),
      
    ),
  );
}
