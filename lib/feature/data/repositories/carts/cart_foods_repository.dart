import 'package:bakery_shop/feature/data/models/carts/cart_food.dart';

abstract class CartFoodsRepository {
  Stream<List<CartFood>> fetchAllCartFood();
  Future<CartFood?> insertCartFood(CartFood cart);
  Future<CartFood?> updateCartFood(CartFood cart);
  Stream<CartFood?> fetchCartFood(CartFood cart);
  Future<void> quantityIncreace(CartFood cart);
  Future<void> quantityDecrease(CartFood cart);
  Future<void> deleteCartFood(CartFood cart);
  Future<void> deleteAllCartFood();
}