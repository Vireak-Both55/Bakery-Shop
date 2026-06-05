import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';

class OrderItems {
  final int? orderItemId;
  final int orderId;
  final int foodId;
  final int quantity;
  final double unitPrice;
  final Food? foods;
  final OrderFoods? foodOrder;

  OrderItems({
    this.orderItemId,
    required this.orderId,
    required this.foodId,
    required this.quantity,
    required this.unitPrice,
    this.foods,
    this.foodOrder,
  });

  factory OrderItems.fromJson(Map<String, dynamic> json) {
    return OrderItems(
      orderId: json["order_id"],
      foodId: json["food_id"],
      quantity: json["quantity"],
      unitPrice: json["unit_price"],
      foods: json["foods"] != null ? Food.fromJson(json["foods"]) : null,
      foodOrder: json["food_orders"] != null
          ? OrderFoods.fromJson(json["food_orders"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "order_id": orderId,
      "food_id": foodId,
      "quantity": quantity,
      "unit_price": unitPrice,
    };
  }
}
