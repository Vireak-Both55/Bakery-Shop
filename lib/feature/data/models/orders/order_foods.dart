import 'package:bakery_shop/feature/data/models/cart_users/cart_user.dart';
import 'package:bakery_shop/feature/data/models/carts/cart_food.dart';
import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';
import 'package:bakery_shop/feature/data/models/payments/payment.dart';

class OrderFoods {
  final int? orderId;
  final String? orderUuId;
  final int paymentTypeId;
  final int cartUserId;
  final double totalPrice;
  final String remark;
  final DateTime? orderDate;
  final DateTime? createdAt;
  final String? billNumber;
  final CartFood? cartFoods;
  final Payment? payments;
  final CartUser? cartUser;
  final OrderItems? orderItems;
  OrderFoods({
    this.orderId,
    this.orderUuId,
    required this.cartUserId,
    required this.paymentTypeId,
    required this.totalPrice,
    required this.remark,
    this.cartFoods,
    this.payments,
    this.billNumber,
    this.cartUser,
    this.createdAt,
    this.orderDate,
    this.orderItems,
  });

  factory OrderFoods.fromJson(Map<String, dynamic> json) {
    return OrderFoods(
      orderId: json["order_id"],
      orderUuId: json["order_uuid"],
      paymentTypeId: json["payment_type_id"],
      cartUserId: json["cart_user_id"],
      totalPrice: json["total_price"],
      remark: json["remark"],
      billNumber: json["bill_number"],
      createdAt: json["created_at"] != null
          ? DateTime.parse(json["created_at"])
          : null,
      orderDate: json["order_date"] != null
          ? DateTime.parse(json["order_date"])
          : null,
      cartFoods: json["cart_foods"] != null
          ? CartFood.fromJson(json["cart_foods"])
          : null,
      payments: json["payments"] != null
          ? Payment.fromJson(json["payments"])
          : null,
      cartUser: json["cart_users"] != null
          ? CartUser.fromJson(json['cart_users'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "payment_type_id": paymentTypeId,
      "total_price": totalPrice,
      "remark": remark,
      "bill_number": billNumber,
      "cart_user_id": cartUserId,
    };
  }
}
