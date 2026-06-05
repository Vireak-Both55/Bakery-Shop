import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TListTileTheme {
  TListTileTheme._();
  static ListTileThemeData lightListTileTheme = ListTileThemeData(
    iconColor: Colors.grey,
    textColor: TBrandColor.primary700,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    minLeadingWidth: 24,
    horizontalTitleGap: 12,
    style: ListTileStyle.list,
  );
}
