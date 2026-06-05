import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:get/get.dart';

class OrderClientBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<OrderController>(OrderController());
  }

}