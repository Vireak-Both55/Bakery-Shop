import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:bakery_shop/feature/modules/admin/cuisines/controllers/cuisine_controller.dart';
import 'package:bakery_shop/feature/modules/admin/currencies/controllers/currency_controller.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/controllers/dashboard_controller.dart';
import 'package:bakery_shop/feature/modules/admin/durations/controllers/duration_controller.dart';
import 'package:bakery_shop/feature/modules/admin/flavors/controllers/flavor_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/view_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/levels/controllers/level_controller.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/payments/controllers/payment_controller.dart';
import 'package:bakery_shop/feature/modules/admin/sizes/controllers/size_controller.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/client/favorites/controllers/favorite_controller.dart';
import 'package:bakery_shop/feature/modules/client/foods/bindings/food_client_binding.dart';
import 'package:bakery_shop/feature/modules/client/foods/controllers/food_client_controller.dart';
import 'package:bakery_shop/feature/modules/client/home/controllers/home_controller.dart';
import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:get/get.dart';
import 'package:bakery_shop/feature/modules/shared/layouts/controllers/main_layout_controller.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class MainLayoutBinding extends Bindings {
  @override
  void dependencies() {
    // =========================================== Admin ======================================
    Get.put<MainLayoutController>(MainLayoutController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<CategoryController>(() => CategoryController(), fenix: true);
    Get.lazyPut<LevelController>(() => LevelController(), fenix: true);
    Get.lazyPut<DurationController>(() => DurationController(), fenix: true);
    Get.lazyPut<CuisineController>(() => CuisineController(), fenix: true);
    Get.lazyPut<FlavorController>(() => FlavorController(), fenix: true);
    Get.lazyPut<SizeController>(() => SizeController(), fenix: true);
    Get.lazyPut<CurrencyController>(() => CurrencyController(), fenix: true);
    Get.lazyPut<PaymentController>(() => PaymentController(), fenix: true);
    Get.lazyPut<FoodController>(() => FoodController(), fenix: true);
    Get.lazyPut<FoodSaleController>(() => FoodSaleController(), fenix: true);
    Get.lazyPut<OrderFoodController>(() => OrderFoodController(), fenix: true);
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.put<ViewFoodController>(ViewFoodController());
    // ====================================== Client ===================================
    Get.put(HomeController());
    Get.lazyPut(() => FavoriteController());
    Get.lazyPut(() => FoodClientController());
    Get.lazyPut(() => CartController());
    Get.lazyPut(() => OrderController());
  }
}
