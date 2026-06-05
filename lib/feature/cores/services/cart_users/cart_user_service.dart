import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/data/models/cart_users/cart_user.dart';
import 'package:bakery_shop/feature/data/repositories/cart_users/cart_user_repository.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CartUserService implements CartUserRepository {
  final _client = Supabase.instance.client;
  final _authService = Get.find<AuthService>();
  // final _storage = Supabase.instance.client.storage;
  final _tblCartUsers = "cart_users";

  @override
  Future<void> inserCartUser() async {
    final userId = _authService.currentUser!.id;
    final insertCartUser = await _client
        .from(_tblCartUsers)
        .insert({"id": userId})
        .select()
        .maybeSingle();
    log("Service cart user insert successful: $insertCartUser");
  }

  @override
  Stream<List<CartUser>> fetchAllCartUser(CartUser cartUser) {
    // TODO: implement fetchAllCartUser
    throw UnimplementedError();
  }

  @override
  Stream<CartUser?> fetchCartUser() {
    final userId = _authService.currentUser!.id;
    final cartUserPayload = _client
        .from(_tblCartUsers)
        .stream(primaryKey: ["cart_user_id"])
        .eq("id", userId)
        .asyncMap((data) async {
          final payload = await _client
              .from(_tblCartUsers)
              .select()
              .maybeSingle();
        });
    return cartUserPayload;
  }
}
