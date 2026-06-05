import 'package:bakery_shop/feature/modules/client/foods/controllers/food_client_controller.dart';
import 'package:get/get.dart';

class FoodClientBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<FoodClientController>(FoodClientController());
  }

}