import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/services/cart_users/cart_user_service.dart';
import 'package:bakery_shop/feature/cores/services/carts/cart_food_service.dart';
import 'package:bakery_shop/feature/data/models/carts/cart_food.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final _cartFoodService = Get.find<CartFoodService>();
  final cartList = <CartFood>[].obs;
  final cart = Rxn<CartFood>();
  final isLoading = false.obs;
  final _authService = Get.find<AuthService>();
  final _cartUserService = Get.find<CartUserService>();
  final cartBageCounter = 0.obs;
  final grantTotal = 0.0.obs;
  final grantTotalReil = 0.0.obs;
  final subTotal = 0.0.obs;
  StreamSubscription? _subCartFood;
  @override
  void onInit() {
    super.onInit();
    _listentAllCartFood();
  }

  @override
  void onClose() {
    _subCartFood?.cancel();
    super.onClose();
  }

  // @override
  // void onReady() {
  //   super.onReady();
  //   refreshCartFood();
  // }

  void refreshCartFood() {
    _listentAllCartFood();
  }

  void _listentAllCartFood() {
    isLoading.value = true;
    try {
      isLoading.value = false;
      _subCartFood = _cartFoodService.fetchAllCartFood().listen((data) {
        cartList.assignAll(data);
        cartBageCounter.value = data.fold(
          0,
          (sum, item) => sum + item.quantity,
        );
        subTotal.value = data.fold(
          0.0,
          (sum, item) => sum + ((item.foods?.amount ?? 0) * item.quantity),
        );
        grantTotal.value = subTotal.value;
        grantTotalReil.value = grantTotal * 4100;
        log("Controller all cart food payload : $cartList");
        log("Controller cart qty total count : $cartBageCounter");
      });
    } catch (e) {
      log("Controller all cart food payload fail : ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removCartFood(CartFood cart) async {
    try {
      final remove = await _cartFoodService.deleteCartFood(cart);
      refreshCartFood();
      log("Controller this food has been remove from cart");
    } catch (e) {
      log("Controller fail to remove this food : ${e.toString()}");
    }
  }

  Future<void> removeAllCart() async {
    try {
      final removeAll = await _cartFoodService.deleteAllCartFood();
      refreshCartFood();
      log("Controller cart has been remove all food.");
    } catch (e) {
      log("Controller fail to remove all food : ${e.toString()}");
    }
  }

  Future<void> increaceQuantity(CartFood cart) async {
    try {
      final increase = await _cartFoodService.insertCartFood(cart);
      log("Controller this food has been increase cart");
    } catch (e) {
      log("Controller fail to increase this food");
    }
  }

  Future<void> decreaseQuantity(CartFood cart) async {
    try {
      final decrease = await _cartFoodService.quantityDecrease(cart);
      refreshCartFood();
      log("Controller this food has been decrease cart");
    } catch (e) {
      log("Controller fail to decrease this food");
    }
  }

  Future<void> addCartFood(Food cart) async {
    isLoading.value = true;
    try {
      final existing = cartList.firstWhereOrNull(
        (item) => item.foodId == cart.foodId,
      );
      if (existing != null) {
        await _cartFoodService.insertCartFood(existing);
        refreshCartFood();
      } else {
        final newCart = CartFood(foodId: cart.foodId, quantity: 1);
        await _cartFoodService.insertCartFood(newCart);
        refreshCartFood();
      }
      log("Controller addCartFood successful");
    } catch (e) {
      log('Controller addCartFood error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
