import 'package:bakery_shop/feature/data/models/cart_users/cart_user.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/data/models/profiles/profile.dart';

class CartFood {
  final int? cartId;
  final String? cartUuId;
  // final String? id;
  final int? cartUserId;
  final int? foodId;
  final int quantity;
  final Food? foods;
  // final Profile? profiles;
  final CartUser? cartUsers;

  CartFood({
    this.cartId,
    this.cartUuId,
    // required this.id,
    required this.foodId,
    required this.quantity,
    this.foods,
    // this.profiles,
    this.cartUserId,
    this.cartUsers,
  });

  factory CartFood.fromJson(Map<String, dynamic> json) {
    return CartFood(
      cartId: json["cart_id"] ?? "",
      cartUuId: json["cart_uuid"] ?? "",
      // id: json['id'] ?? "",
      cartUserId: json["cart_user_id"],
      foodId: json["food_id"] ?? "",
      quantity: json["quantity"] ?? 0,
      foods: json["foods"] != null ? Food.fromJson(json["foods"]) : null,
      // profiles: json["profiles"] != null
      //     ? Profile.fromJson(json["profiles"])
      //     : null,
      cartUsers: json["cart_users"] != null
          ? CartUser.fromJson(json["cart_users"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'id': id,
      "cart_user_id": cartUserId,
      "food_id": foodId, "quantity": quantity,
    };
  }
}
