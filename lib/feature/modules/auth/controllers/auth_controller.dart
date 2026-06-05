import 'dart:developer';
// import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';
import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/storage/local_storage.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final _authService = Get.find<AuthService>();
  final _localStorage = Get.find<LocalStorage>();
  final txtUsername = TextEditingController();
  final txtEmail = TextEditingController();
  final txtPassword = TextEditingController();
  final isLoading = true.obs;
  @override
  void onInit() async {
    super.onInit();
    await _authListent();
  }

  Future<void> _authListent() async {
    _authService.authStateChanges.listen((event) {
      isLoading.value = true;
      if (_authService.currentUser != null) {
        log('User signed in: ${_authService.currentUser!.email}');
      } else {
        log('User signed out');
      }
      isLoading.value = false;
    });
  }

  void clear() {
    txtUsername.clear();
    txtPassword.clear();
    txtEmail.clear();
  }

  Future<void> signIn() async {
    try {
      await _authService.signIn(txtEmail.text, txtPassword.text);
      final token = await _authService.getSession();
      await _localStorage.saveToken(token);
      final getToken = _localStorage.getToken();
      log('User signed in: ${_authService.currentUser!.email}');
      log("User Token : $getToken`");
      Get.offAllNamed(AppPage.menu);
    } catch (e) {
      log('Sign In Error: $e');
    }
  }

  Future<void> signOut() async {
    try {
      await _authService.signOut();
      await _localStorage.clearToken();
      final getToken = _localStorage.getToken();
      log('User signed out: ${_authService.currentUser?.email ?? 'No user'}');
      log("User Token after sign out: $getToken`");
      Get.offAllNamed(AppPage.signIn);
    } catch (e) {
      log('Sign Out Error: $e');
    }
  }

  Future<void> signUp() async {
    try {
      await _authService.signUp(
        txtUsername.text,
        txtEmail.text,
        txtPassword.text,
      );
      final token = await _authService.getSession();
      await _localStorage.saveToken(token);
      final getToken = _localStorage.getTokenUser();
      isLoading.value = true;
      Get.offAllNamed(AppPage.menu);
      log('User signed up: ${_authService.currentUser!.email}');
      log("User Token : $getToken`");
      final getRole = _localStorage.getRoloe();
      log("User Role : $getRole`");
      isLoading.value = false;
    } catch (e) {
      log('Sign Up Error: $e');
    }
  }

  Future<void> changePasswordByEmail(String email) async {
    try {
      final changePass = await _authService.resetPassword(email);
      log("AuthController: Password changed successfully");
    } catch (e) {
      log("AuthController: Fail to reset Password.");
    }
  }

  Future<void> changeEmail(String email) async {
    try {
      final changeEmail = await _authService.resetEmail(email);
      log("AuthController: Email changed successfully");
    } catch (e) {
      log("AuthController: Fail to reset Email.");
    }
  }
}
