import 'package:bakery_shop/feature/modules/admin/durations/controllers/duration_controller.dart';
import 'package:get/get.dart';

class DurationBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DurationController>(DurationController());
  }

}