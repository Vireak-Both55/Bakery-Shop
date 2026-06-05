import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TCardTheme {
  TCardTheme._();

  static CardThemeData lightCardTheme = CardThemeData(
    elevation: 4,
    color: Colors.white,
    shadowColor: Colors.black.withOpacity(0.12),
    surfaceTintColor: Colors.transparent,
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );
}
