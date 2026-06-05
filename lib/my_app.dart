import 'package:bakery_shop/feature/bindings/init_binding.dart';
import 'package:bakery_shop/feature/cores/utils/app_theme.dart';
import 'package:bakery_shop/feature/modules/admin/foods/bindings/food_binding.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/food_sale_screen.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/food_screen.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/view_food_screen.dart';
import 'package:bakery_shop/feature/modules/admin/orders/views/order_recipe_screen.dart';
import 'package:bakery_shop/feature/modules/client/carts/views/cart_screen.dart';
import 'package:bakery_shop/feature/modules/client/favorites/bindings/favorite_binding.dart';
import 'package:bakery_shop/feature/modules/client/favorites/views/favorite_screen.dart';
import 'package:bakery_shop/feature/modules/client/foods/bindings/food_client_binding.dart';
import 'package:bakery_shop/feature/modules/client/foods/view/food_client_screen.dart';
import 'package:bakery_shop/feature/modules/client/home/bindings/home_binding.dart';
import 'package:bakery_shop/feature/modules/client/orders/bindings/order_client_binding.dart';
import 'package:bakery_shop/feature/modules/client/orders/views/order_history_screen.dart';
import 'package:bakery_shop/feature/modules/profiles/views/edit_profile_screen.dart';
import 'package:bakery_shop/feature/modules/shared/layouts/bindings/main_layout_binding.dart';
import 'package:bakery_shop/feature/modules/shared/layouts/views/main_layout_screen.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/views/dashboard_screen.dart';
import 'package:bakery_shop/feature/modules/auth/bindings/auth_binding.dart';
import 'package:bakery_shop/feature/modules/auth/views/sign_in_screen.dart';
import 'package:bakery_shop/feature/modules/auth/views/sign_up_screen.dart';
import 'package:bakery_shop/feature/modules/client/home/views/home_screen.dart';
import 'package:bakery_shop/feature/modules/profiles/bindings/profile_binding.dart';
import 'package:bakery_shop/feature/modules/profiles/views/profile_screen.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:bakery_shop/feature/routes/middlewares/admin_middleware.dart';
import 'package:bakery_shop/feature/routes/middlewares/auth_middleware.dart';
import 'package:bakery_shop/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: InitBinding(),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppPage.initial,
      getPages: [
        GetPage(
          name: AppPage.initial,
          page: () => const SplashScreen(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.menu,
          page: () => const MainLayoutScreen(),
          binding: MainLayoutBinding(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.signIn,
          page: () => const SignInScreen(),
          binding: AuthBinding(),
        ),
        GetPage(
          name: AppPage.signUp,
          page: () => const SignUpScreen(),
          binding: AuthBinding(),
        ),
        GetPage(
          name: AppPage.profile,
          page: () => const ProfileScreen(),
          binding: ProfileBinding(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.dashboard,
          page: () => const DashboardScreen(),
          middlewares: [AdminMiddleware(), AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.editProfile,
          page: () => const EditProfileScreen(),
          binding: ProfileBinding(),
          middlewares: [AuthMiddleware()],
        ),

        GetPage(
          name: AppPage.foodScreen,
          page: () => const FoodScreen(),
          binding: FoodBinding(),
          middlewares: [AuthMiddleware()],
        ),

        GetPage(
          name: AppPage.foodViewAllFood,
          page: () => const ViewFoodScreen(),
          binding: FoodBinding(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.foodSaleScreen,
          page: () => FoodSaleScreen(),
          binding: FoodBinding(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.home,
          page: () => const HomeScreen(),
          binding: HomeBinding(),
          middlewares: [AuthMiddleware()],
        ),  

        GetPage(
          name: AppPage.favorite,
          page: () => FavoriteScreen(),
          binding: FavoriteBinding(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.foodClientScreen,
          page: () => FoodClientScreen(),
          binding: FoodClientBinding(),
          middlewares: [AuthMiddleware()],
        ),

        GetPage(
          name: AppPage.cartClientScreen,
          page: () => CartScreen(),
          middlewares: [AuthMiddleware()],
        ),
        
        GetPage(
          name: AppPage.orderRecipeScreen,
          page: () => const OrderRecipeScreen(),
          middlewares: [AuthMiddleware()],
        ),
        GetPage(
          name: AppPage.orderHistoryScreen,
          binding: OrderClientBinding(),
          page: () => const OrderHistoryScreen(),
          middlewares: [AuthMiddleware()],
        ),
      ],
    );
  }
}
