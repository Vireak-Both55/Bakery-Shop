import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/services/cart_users/cart_user_service.dart';
import 'package:bakery_shop/feature/cores/services/carts/cart_food_service.dart';
import 'package:bakery_shop/feature/cores/services/categories/category_service.dart';
import 'package:bakery_shop/feature/cores/services/cuisines/cuisine_service.dart';
import 'package:bakery_shop/feature/cores/services/currency/currency_service.dart';
import 'package:bakery_shop/feature/cores/services/durations/duration_service.dart';
import 'package:bakery_shop/feature/cores/services/flavors/flavor_service.dart';
import 'package:bakery_shop/feature/cores/services/food_recipes/food_recipe_service.dart';
import 'package:bakery_shop/feature/cores/services/foods/food_service.dart';
import 'package:bakery_shop/feature/cores/services/levels/level_service.dart';
import 'package:bakery_shop/feature/cores/services/order_items/order_item_service.dart';
import 'package:bakery_shop/feature/cores/services/orders/order_food_service.dart';
import 'package:bakery_shop/feature/cores/services/payments/payment_service.dart';
import 'package:bakery_shop/feature/cores/services/profiles/profile_service.dart';
import 'package:bakery_shop/feature/cores/services/sizes/size_service.dart';
import 'package:bakery_shop/feature/data/models/cart_users/cart_user.dart';
// import 'package:bakery_shop/feature/cores/storage/local_storage.dart';
import 'package:get/get.dart';

class InitBinding extends Bindings {
  @override
  void dependencies() {
    // Get.put(LocalStorage());
    Get.put(AuthService());
    Get.put(ProfileService());
    Get.put(CategoryService());
    Get.put(LevelService());
    Get.put(DurationService());
    Get.put(CuisineService());
    Get.put(FlavorService());
    Get.put(FoodRecipeService());
    Get.put(SizeService());
    Get.put(CurrencyService());
    Get.put(FoodService());
    Get.put(PaymentService());
    Get.put(CartUserService());
    Get.put(CartFoodService());
    Get.put(OrderFoodService());
    Get.put(OrderItemService());
  }
}
