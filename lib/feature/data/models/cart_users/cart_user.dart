import 'package:bakery_shop/feature/data/models/profiles/profile.dart';

class CartUser {
  final int? cartUserId;
  final String id;
  final Profile? profiles;

  CartUser({this.cartUserId, required this.id, this.profiles});
  factory CartUser.fromJson(Map<String, dynamic> json) {
    return CartUser(
      id: json['id'],
      profiles: json["profiles"] != null
          ? Profile.fromJson(json["profiles"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id};
  }
}
