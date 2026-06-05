import 'package:bakery_shop/feature/modules/admin/currencies/controllers/currency_controller.dart';
import 'package:get/get.dart';

class CurrencyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CurrencyController>(() => CurrencyController());
  }
}
