import 'package:bakery_shop/feature/modules/admin/payments/controllers/payment_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:get/get.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CartController>(CartController());
  }
}
