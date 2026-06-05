import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/cart_users/cart_user_service.dart';
import 'package:bakery_shop/feature/data/models/cart_users/cart_user.dart';
import 'package:get/get.dart';

class CartUserController extends GetxController {
  final cartUser = Rxn<CartUser>();
  final _cartUserService = Get.find<CartUserService>();
  // Stream<CartUser?> getCartUser(){
  //   try {
  //     final payload =  _cartUserService.fetchCartUser();
  //     return payload;
  //   } catch (e) {
  //     log("Controller fail to fetch cartt user : ${e.toString()}");
  //   }
  // }
  
}