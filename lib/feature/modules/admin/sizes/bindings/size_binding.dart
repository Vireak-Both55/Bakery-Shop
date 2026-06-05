import 'package:bakery_shop/feature/modules/admin/sizes/controllers/size_controller.dart';
import 'package:get/get.dart';

class SizeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SizeController());
  }
}
