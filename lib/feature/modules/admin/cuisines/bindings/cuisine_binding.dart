import 'package:bakery_shop/feature/modules/admin/cuisines/controllers/cuisine_controller.dart';
import 'package:get/get.dart';

class CuisineBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CuisineController>(CuisineController());
  }

}