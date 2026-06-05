import 'package:bakery_shop/feature/data/models/carts/cart_food.dart';
import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';

abstract class OrderItemRepository {
  Stream<List<OrderItems>> fetchAllOrderItem();
  Future<void> insertOrderItem(OrderItems order);
  Stream<List<OrderItems>> fetchOrderItemById(int order);

}