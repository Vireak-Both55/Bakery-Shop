import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/services/cart_users/cart_user_service.dart';
import 'package:bakery_shop/feature/data/models/carts/cart_food.dart';
import 'package:bakery_shop/feature/data/repositories/carts/cart_foods_repository.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CartFoodService implements CartFoodsRepository {
  final _client = Supabase.instance.client;
  final _authService = Get.find<AuthService>();
  final _cartUserService = Get.find<CartUserService>();
  final _tblCarts = "carts";

  // Future<int> _getOrCreateCartUserId() async {
  //   final userId = _authService.currentUser!.id;
  //   var cartUserRow = await _client
  //       .from('cart_users')
  //       .select()
  //       .eq('id', userId)
  //       .maybeSingle();
  //   if (cartUserRow == null) {
  //     cartUserRow = await _client
  //         .from('cart_users')
  //         .insert({'id': userId})
  //         .select()
  //         .single();
  //   }
  //   return cartUserRow['cart_user_id'] as int;
  // }

  @override
  Stream<List<CartFood>> fetchAllCartFood() {
    return Stream.fromFuture(
      _client
          .from('cart_users')
          .select('cart_user_id')
          .eq('id', _authService.currentUser!.id)
          .single(),
    ).asyncExpand((userRecord) {
      final int verifiedCartUserId = userRecord['cart_user_id'] as int;
      return _client
          .from(_tblCarts)
          .stream(primaryKey: ["cart_id"])
          .eq("cart_user_id", verifiedCartUserId)
          .asyncMap((data) async {
            final enriched = await _client
                .from(_tblCarts)
                .select('''
                *,
                foods:foods(
                  *,
                  sizes:sizes(*),
                  currencies:currency_type(*),
                  foodRecipes:food_recipe(
                    *,
                    category:categories(*),
                    cuisine:cuisines(*),
                    flavors:flavors(*),
                    level:levels(*),
                    duration:duration_in_min(*)
                  )
                ),
                cart_users(id)
              ''')
                .eq("cart_user_id", verifiedCartUserId);

            log(
              "Service all cart food payload : ${enriched.map((e) => CartFood.fromJson(e)).toList()}",
            );
            return enriched.map((e) => CartFood.fromJson(e)).toList();
          });
    });
  }

  @override
  Stream<CartFood?> fetchCartFood(CartFood cart) {
    return _client
        .from(_tblCarts)
        .stream(primaryKey: ["food_id"])
        .eq("id", _authService.currentUser!.id)
        .asyncMap((data) async {
          final enriched = await _client.from(_tblCarts).select('''
              *,
              foods:foods(
              *,
              sizes:sizes(*),
              currencies:currency_type(*),
              foodRecipes:food_recipe(
              *,
              category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
              )
              ),
              profiles:profiles(*)
            ''');
        });
  }

  @override
  Future<CartFood?> insertCartFood(CartFood cart) async {
    try {
      final userId = _authService.currentUser!.id;
      var cartUserRow = await _client
          .from('cart_users')
          .select()
          .eq('id', userId)
          .maybeSingle();
      if (cartUserRow == null) {
        await _cartUserService.inserCartUser();
      }
      final derivedCartUserId = cartUserRow!['cart_user_id'] as int;
      final existing = await _client
          .from(_tblCarts)
          .select()
          .eq('cart_user_id', derivedCartUserId)
          .eq('food_id', cart.foodId!)
          .maybeSingle();
      if (existing != null) {
        final updated = await _client
            .from(_tblCarts)
            .update({'quantity': existing['quantity'] + 1})
            .eq('cart_id', existing['cart_id'])
            .select()
            .single();
        return CartFood.fromJson(updated);
      }
      final response = await _client
          .from(_tblCarts)
          .insert({
            "cart_user_id": derivedCartUserId,
            "food_id": cart.foodId,
            "quantity": 1,
          })
          .select()
          .single();
      return CartFood.fromJson(response);
    } catch (e) {
      log('insertCartFood error: $e');
      return null;
    }
  }

  @override
  Future<void> quantityIncreace(CartFood cart) async {
    final increaceQuantity = await _client
        .from(_tblCarts)
        .update({"quantity": cart.quantity + 1})
        .eq("cart_id", cart.cartId!)
        .eq("id", _authService.currentUser!.id);
    log("Service quantity increased : $increaceQuantity");
  }

  @override
  Future<CartFood?> updateCartFood(CartFood cart) {
    // TODO: implement updateCartFood
    throw UnimplementedError();
  }

  @override
  Future<void> deleteCartFood(CartFood cart) async {
    final userId = _authService.currentUser!.id;
    var cartUserRow = await _client
        .from('cart_users')
        .select()
        .eq('id', userId)
        .maybeSingle();
    if (cartUserRow == null) {
      await _cartUserService.inserCartUser();
    }
    final derivedCartUserId = cartUserRow!['cart_user_id'] as int;
    final deleteCart = await _client
        .from(_tblCarts)
        .delete()
        .eq("cart_id", cart.cartId!)
        .eq('cart_user_id', derivedCartUserId)
        .select();
    log("Service cart item deleted : $deleteCart ");
  }

  @override
  Future<void> quantityDecrease(CartFood cart) async {
    final userId = _authService.currentUser!.id;
    var cartUserRow = await _client
        .from('cart_users')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (cartUserRow == null) {
      await _cartUserService.inserCartUser();
    }
    final derivedCartUserId = cartUserRow!['cart_user_id'] as int;
    if (cart.quantity <= 1) {
      await deleteCartFood(cart);
      log("Service: Item deleted because quantity reached 0");
      return;
    }
    final decreaseQuantity = await _client
        .from(_tblCarts)
        .update({"quantity": cart.quantity - 1})
        .eq("cart_id", cart.cartId!)
        .eq("cart_user_id", derivedCartUserId);
    log("Service quantity decrease : $decreaseQuantity");
  }

  @override
  Future<void> deleteAllCartFood() async {
    // try {
    //   final userId = _authService.currentUser!.id;
    //   var cartUserRow = await _client
    //       .from('cart_users')
    //       .select()
    //       .eq('id', userId)
    //       .maybeSingle();
    //   if (cartUserRow == null) return;
    //   final derivedCartUserId = cartUserRow['cart_user_id'] as int;
    //   await _client
    //       .from(_tblCarts)
    //       .update({'quantity': 0})
    //       .eq('cart_user_id', derivedCartUserId);
    //   log("Service: Active basket reset to 0 manually. History preserved!");
    // } catch (e) {
    //   log("Service deleteAllCartFood error: $e");
    // }
    final userId = _authService.currentUser!.id;
    var cartUserRow = await _client
        .from('cart_users')
        .select()
        .eq('id', userId)
        .maybeSingle();
    if (cartUserRow == null) {
      await _cartUserService.inserCartUser();
    }
    final derivedCartUserId = cartUserRow!['cart_user_id'] as int;
    final deleteCart = await _client
        .from(_tblCarts)
        .delete()
        .eq('cart_user_id', derivedCartUserId)
        .select();
    log("Service cart item deleted : $deleteCart ");
  }
}
