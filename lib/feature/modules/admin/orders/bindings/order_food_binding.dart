import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:get/get.dart';

class OrderFoodBinding extends Bindings{
  @override
  void dependencies() {
    Get.put<OrderFoodController>(OrderFoodController());
  } 

}