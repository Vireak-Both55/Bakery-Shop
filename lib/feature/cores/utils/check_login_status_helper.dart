import 'package:bakery_shop/feature/cores/storage/local_storage.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:get/route_manager.dart';

class CheckLoginStatusHelper {
  static Future<void> isLogin() async{
    final token = await LocalStorage().getToken();
    if (token != null && token.isNotEmpty) {
     Get.toNamed(AppPage.menu);
    } else {
      Get.toNamed(AppPage.signIn);
    }
  }
}