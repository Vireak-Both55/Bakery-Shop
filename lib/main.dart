import 'package:bakery_shop/feature/cores/constants/api_contant.dart';
import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/services/profiles/profile_service.dart';
import 'package:bakery_shop/my_app.dart';
import 'package:bakery_shop/feature/cores/storage/local_storage.dart'
    as app_storage;
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: ApiContant.supabaseUrl,
    anonKey: ApiContant.anonKey,
  );
  // app_storage.LocalStorage().clearToken();
  final localStorage = app_storage.LocalStorage();
  await localStorage.init();
  Get.put(localStorage);
  Get.put(AuthService());
  Get.put(ProfileService());
  runApp(const MyApp());
}
