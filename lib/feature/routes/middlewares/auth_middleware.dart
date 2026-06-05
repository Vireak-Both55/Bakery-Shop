import 'package:bakery_shop/feature/cores/storage/local_storage.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;
  @override
  RouteSettings? redirect(String? route) {
    final token = Get.find<LocalStorage>().getToken();
    if (route == AppPage.menu || route == AppPage.signIn) return null;
    return (token == null || token.isEmpty)
        ? const RouteSettings(name: AppPage.signIn)
        : null;
  }
}
