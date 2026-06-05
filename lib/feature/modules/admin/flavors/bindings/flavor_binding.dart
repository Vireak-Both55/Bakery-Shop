import 'package:bakery_shop/feature/modules/admin/flavors/controllers/flavor_controller.dart';
import 'package:get/get.dart';

class FlavorBinding extends Bindings{
  @override
  void dependencies() {
    Get.put<FlavorController>(FlavorController());
  }

}