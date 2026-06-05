import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/storage/local_storage.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminMiddleware extends GetMiddleware {
  final authService = Get.find<AuthService>();
  final _localStorage = Get.find<LocalStorage>();

  @override
  int? get priority => 2;

  @override
  RouteSettings? redirect(String? route) {
    final savedRole = _localStorage.getRoloe();
    if (savedRole == "1") {
      return null;
    }
    return const RouteSettings(name: AppPage.home);
  }
}
