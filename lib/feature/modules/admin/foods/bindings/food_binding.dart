import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:bakery_shop/feature/modules/admin/cuisines/controllers/cuisine_controller.dart';
import 'package:bakery_shop/feature/modules/admin/currencies/controllers/currency_controller.dart';
import 'package:bakery_shop/feature/modules/admin/durations/controllers/duration_controller.dart';
import 'package:bakery_shop/feature/modules/admin/flavors/controllers/flavor_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/view_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/levels/controllers/level_controller.dart';
import 'package:bakery_shop/feature/modules/admin/sizes/controllers/size_controller.dart';
import 'package:get/get.dart';

class FoodBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CategoryController());
    Get.put(LevelController());
    Get.put(DurationController());
    Get.put(CuisineController());
    Get.put(FlavorController());
    Get.put(FoodController());
    Get.put(ViewFoodController());
    Get.put(SizeController());
    Get.put(CurrencyController());
    Get.put(FoodSaleController());
    Get.put(FoodController());
  }
}
