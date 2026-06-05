import 'dart:developer';
import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/views/dashboard_screen.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/view_food_screen.dart';
import 'package:bakery_shop/feature/modules/admin/orders/views/order_admin_screen.dart';
import 'package:bakery_shop/feature/modules/client/favorites/views/favorite_screen.dart';
import 'package:bakery_shop/feature/modules/client/foods/view/food_client_screen.dart';
import 'package:bakery_shop/feature/modules/client/home/views/home_screen.dart';
import 'package:bakery_shop/feature/modules/client/orders/views/order_history_screen.dart';
import 'package:bakery_shop/feature/modules/profiles/views/profile_screen.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainLayoutController extends GetxController {
  final _authService = Get.find<AuthService>();
  final currentIndex = 0.obs;
  final role = ''.obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadRole();
  }

  Future<void> _loadRole() async {
    isLoading.value = true;
    final fetchedRole = await _authService.getRole();
    log("fetch Role: $fetchedRole");
    role.value = fetchedRole ?? '2';
    log('isAdmin: $isAdmin');
    isLoading.value = false;
  }

  bool get isAdmin => role.value == '1';

  List<Widget> get _adminScreens => [
    DashboardScreen(),
    ViewFoodScreen(),
    OrderAdminScreen(),
    ProfileScreen(),
  ];

  List<Widget> get _clientScreens => [
    HomeScreen(),
    FoodClientScreen(),
    FavoriteScreen(),
    OrderHistoryScreen(),
    ProfileScreen(),
  ];

  List<Widget> get screens => isAdmin ? _adminScreens : _clientScreens;

  Widget get currentScreen => screens[currentIndex.value];

  final _adminNavItems = const [
    CurvedNavigationBarItem(
      child: Icon(Icons.dashboard, color: Colors.white),
      label: TText.dashBoard,
      labelStyle: TextStyle(color: Colors.white),
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.breakfast_dining, color: Colors.white),
      label: TText.food,
      labelStyle: TextStyle(color: Colors.white),
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.receipt_long, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.orderAdmin,
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.person, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.profileAdmin,
    ),
  ];

  final _clientNavItems = const [
    CurvedNavigationBarItem(
      child: Icon(Icons.home, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.homeClient,
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.breakfast_dining, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.foodClient,
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.favorite, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.favoriteClient,
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.history, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.orderHistory,
    ),
    CurvedNavigationBarItem(
      child: Icon(Icons.person, color: Colors.white),
      labelStyle: TextStyle(color: Colors.white),
      label: TText.profileClient,
    ),
  ];

  List<CurvedNavigationBarItem> get navItem =>
      isAdmin ? _adminNavItems : _clientNavItems;

  void changeTab(int index) {
    final lastIndex = navItem.length - 1;
    if (isAdmin) {
      switch (index) {
        case 0:
          currentIndex.value = 0;
        case 1:
          currentIndex.value = 1;
        case 2:
          currentIndex.value = 2;
        case 3:
          currentIndex.value = 3;
      }
    }
    switch (index) {
      case 0:
        currentIndex.value = 0;
      case 1:
        currentIndex.value = 1;
      case 2:
        currentIndex.value = 2;
      case 3:
        currentIndex.value = 3;
      case 4:
        currentIndex.value = 4;
    }
    currentIndex.value = index;
  }
}
