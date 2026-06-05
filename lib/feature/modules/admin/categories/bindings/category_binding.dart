import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:get/get.dart';

class CategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CategoryController>(CategoryController());
  }

}