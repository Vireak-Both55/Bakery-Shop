import 'package:bakery_shop/feature/modules/admin/dashboard/controllers/dashboard_controller.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:get/get.dart';

class DashboardBinding  extends Bindings{
  @override
  void dependencies() {
  Get.put<AuthController>(AuthController());
  Get.put<DashboardController>(DashboardController());
  }
}