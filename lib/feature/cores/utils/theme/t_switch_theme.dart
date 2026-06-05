import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TSwitchTheme {
  TSwitchTheme._();
  static SwitchThemeData lightTSwitchTheme = SwitchThemeData(
    trackColor: MaterialStateProperty.resolveWith<Color>((states) {
      if (states.contains(MaterialState.selected)) {
        return TBrandColor.primary600;
      }
      return Colors.grey;
    }),
    thumbColor: MaterialStateProperty.resolveWith<Color>((states) {
      if (states.contains(MaterialState.selected)) {
        return Colors.white;
      }
      return TBrandColor.softWhite;
    }),
  );
}
