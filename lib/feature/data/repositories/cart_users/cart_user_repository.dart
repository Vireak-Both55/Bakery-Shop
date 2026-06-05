import 'package:bakery_shop/feature/data/models/cart_users/cart_user.dart';

abstract class CartUserRepository {
  Future<void> inserCartUser();
  Stream<CartUser?> fetchCartUser();
  Stream<List<CartUser>> fetchAllCartUser(CartUser cartUser);

}