import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/data/repositories/orders/order_food_repository.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderFoodService implements OrderFoodRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _authService = Get.find<AuthService>();
  final _tblOrderFood = "purches_orders";
  @override
  Stream<List<OrderFoods>> fetchAllOrderFood() {
    return _client.from(_tblOrderFood).stream(primaryKey: ["order_id"]).asyncMap((
      data,
    ) async {
      final enriched = await _client.from(_tblOrderFood).select('''
              *,
              cart_users:cart_users(
              *,
              profiles:profiles(*)
              ),
              payments:payment_types(*)
            ''');
      log(
        "Service all order food payload : ${enriched.map((e) => OrderFoods.fromJson(e)).toList()}",
      );
      return enriched.map((e) => OrderFoods.fromJson(e)).toList();
    });
  }

  @override
  Future<OrderFoods?> insertOrderFood(OrderFoods order) async {
    final insert = await _client
        .from(_tblOrderFood)
        .insert(order.toJson())
        .select()
        .maybeSingle();
    log("Service order food insert successful. : $insert");
    if (insert == null) return null;
    return OrderFoods.fromJson(insert);
  }

  @override
  Stream<double?> sumAmountOrderFood() {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day).toIso8601String();
    return _client
        .from(_tblOrderFood)
        .stream(primaryKey: ["order_id"])
        .gte('created_at', todayStart)
        .map((data) {
          if (data.isEmpty) return 0.0;
          return data.fold<double>(0.0, (previousValue, row) {
            final amount =
                double.tryParse(row['total_price']?.toString() ?? '0') ?? 0.0;
            return previousValue + amount;
          });
        });
  }

  @override
  Future<int?> fetchOnlyOrderId() async {
    try {
      final Map<String, dynamic>? data = await _client
          .from(_tblOrderFood)
          .select('order_id')
          .maybeSingle();

      if (data == null) return null;
      return data['order_id'] as int?;
    } catch (e) {
      log("Error fetching single order ID: $e");
      return null;
    }
  }

  @override
  Stream<List<OrderFoods>> fetchAllOrderFoodToday() {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day).toIso8601String();
    return _client
        .from(_tblOrderFood)
        .stream(primaryKey: ["order_id"])
        .gte("created_at", todayStart)
        .asyncMap((data) async {
          final enriched = await _client
              .from(_tblOrderFood)
              .select('''
              *,
              cart_users:cart_users(
              *,
              profiles:profiles(*)
              ),
              payments:payment_types(*)
            ''')
              .gte("created_at", todayStart);
          log(
            "Service all order food payload : ${enriched.map((e) => OrderFoods.fromJson(e)).toList()}",
          );
          return enriched.map((e) => OrderFoods.fromJson(e)).toList();
        });
  }

  @override
  Stream<List<OrderFoods>> fetchOrderItemHistory() {
    final userId = _authService.currentUser!.id;
    return Stream.fromFuture(
      _client
          .from('cart_users')
          .select('cart_user_id')
          .eq('id', userId)
          .maybeSingle(),
    ).asyncExpand((cartUserRecord) {
      if (cartUserRecord == null) return Stream.value(<OrderFoods>[]);
      final currentCartUserId = cartUserRecord['cart_user_id'];
      return _client
          .from(_tblOrderFood)
          .stream(primaryKey: ["order_id"])
          .eq('cart_user_id', currentCartUserId)
          .asyncMap((_) async {
            final enriched = await _client
                .from(_tblOrderFood)
                .select('''
                *,
                cart_users:cart_users(
                  *,
                  profiles:profiles(*)
                ),
                payments:payment_types(*)
              ''')
                .eq('cart_user_id', currentCartUserId);
            return enriched
                .map<OrderFoods>((e) => OrderFoods.fromJson(e))
                .toList();
          });
    });
  }

  @override
  Stream<List<OrderFoods>> fetchOrderItemHistoryToday() {
    final userId = _authService.currentUser!.id;
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day).toIso8601String();
    return Stream.fromFuture(
      _client
          .from('cart_users')
          .select('cart_user_id')
          .eq('id', userId)
          .maybeSingle(),
    ).asyncExpand((cartUserRecord) {
      if (cartUserRecord == null) return Stream.value(<OrderFoods>[]);
      final currentCartUserId = cartUserRecord['cart_user_id'];
      return _client
          .from(_tblOrderFood)
          .stream(primaryKey: ["order_id"])
          .eq('cart_user_id', currentCartUserId)
          .asyncMap((_) async {
            final enriched = await _client
                .from(_tblOrderFood)
                .select('''
                *,
                cart_users:cart_users(
                  *,
                  profiles:profiles(*)
                ),
                payments:payment_types(*)
              ''')
                .gte("created_at", todayStart)
                .eq('cart_user_id', currentCartUserId);
            return enriched
                .map<OrderFoods>((e) => OrderFoods.fromJson(e))
                .toList();
          });
    });
  }

  @override
  Stream<OrderFoods?> fetchOrderFoodById(int? orderId) {
    return _client
        .from(_tblOrderFood)
        .stream(primaryKey: ["order_id"])
        .eq("order_id", orderId!)
        .asyncMap((data) async {
          if (data.isEmpty) return null;
          final enriched = await _client
              .from(_tblOrderFood)
              .select('''
          *,
          cart_users:cart_users(
            *,
            profiles:profiles(*)
          ),
          payments:payment_types(*)
        ''')
              .eq("order_id", orderId)
              .maybeSingle();
          if (enriched == null) return null;
          return OrderFoods.fromJson(enriched);
        });
  }

  @override
  Future<void> deleteFoodHistory(int? id) async {
    final deleteOrder = await _client
        .from(_tblOrderFood)
        .delete()
        .eq("order_id", id!)
        .select()
        .single();
    log("Service history order deleted : $deleteOrder");
  }
}
