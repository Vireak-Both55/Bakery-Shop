import 'package:bakery_shop/feature/modules/admin/levels/controllers/level_controller.dart';
import 'package:get/get.dart';

class LevelBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<LevelController>(LevelController());   
  }
}