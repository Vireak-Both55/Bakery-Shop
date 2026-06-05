import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';

abstract class OrderFoodRepository {
  Stream<List<OrderFoods>> fetchAllOrderFood();
  Stream<List<OrderFoods>> fetchAllOrderFoodToday();
  Future<OrderFoods?> insertOrderFood(OrderFoods order);
  Stream<double?> sumAmountOrderFood();
  Future<void> fetchOnlyOrderId();
  Stream<List<OrderFoods>> fetchOrderItemHistory();
  Stream<List<OrderFoods>> fetchOrderItemHistoryToday();
  Stream<OrderFoods?> fetchOrderFoodById(int? orderId);
  Future<void> deleteFoodHistory(int? id);
}