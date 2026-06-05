import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_app_bar_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_bottom_navigation_bar_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_card_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_elevated_button_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_floating_action_button_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_list_tile_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_outline_button_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_switch_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_tab_bar_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_text_form_field_theme.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_text_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: "Roboto",
    textTheme: TTextTheme.lightTextTheme,
    brightness: Brightness.light,
    primaryColor: TBrandColor.primary600,
    scaffoldBackgroundColor: TBrandColor.softWhite,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: TOutlineButtonTheme.lightOutlineButton,
    bottomNavigationBarTheme:
        TBottomNavigationBarTheme.lightBottomNavigationBar,
    cardTheme: TCardTheme.lightCardTheme,
    listTileTheme: TListTileTheme.lightListTileTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    floatingActionButtonTheme:
        TFloatingActionButtonTheme.lightFloatingActionButtonTheme,
    tabBarTheme: TTabBarTheme.lightTabBarThemeData,
    switchTheme: TSwitchTheme.lightTSwitchTheme,
  );
}
