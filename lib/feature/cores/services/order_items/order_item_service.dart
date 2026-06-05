import 'dart:developer';

import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';
import 'package:bakery_shop/feature/data/repositories/order_items/order_item_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderItemService implements OrderItemRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblOrderItems = "order_items";
  @override
  Stream<List<OrderItems>> fetchAllOrderItem() {
    return _client
        .from(_tblOrderItems)
        .stream(primaryKey: ["order_item_id"])
        .asyncMap((data) async {
          final orderItemPayload = await _client.from(_tblOrderItems).select('''
                *,
                foods:foods(
                  *,
                  sizes:sizes(*),
                  currencies:currency_type(*),
                  foodRecipes:food_recipe(
                    *,
                    category:categories(*),
                    cuisine:cuisines(*),
                    flavors:flavors(*),
                    level:levels(*),
                    duration:duration_in_min(*)
                  )
                )
              ''');
          return orderItemPayload.map((e) => OrderItems.fromJson(e)).toList();
        });
  }

  @override
  Future<void> insertOrderItem(OrderItems order) async {
    final insertOrderItem = await _client
        .from(_tblOrderItems)
        .insert(order.toJson())
        .select('''
              *,
              foods:foods(*,
              sizes:sizes(*),
              currencies:currency_type(*),
              foodRecipes:food_recipe(*,category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
              )
              ),
              food_orders:purches_orders(
              *,
              payments:payment_types(*),
              cart_users:cart_users(*,
              profiles:profiles(*)
              )
              )

        ''');
    log("Service order item insert successful : $insertOrderItem");
  }

  @override
  Stream<List<OrderItems>> fetchOrderItemById(int order) {
    return _client
        .from(_tblOrderItems)
        .stream(primaryKey: ["order_item_id"])
        .asyncMap((data) async {
          final orderItemPayload = await _client
              .from(_tblOrderItems)
              .select('''
              *,
              foods:foods(*,
              sizes:sizes(*),
              currencies:currency_type(*),
              foodRecipes:food_recipe(*,category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
              )
              ),
              food_orders:purches_orders(
              *,
              payments:payment_types(*),
              cart_users:cart_users(*,
              profiles:profiles(*)
              )
              )
        ''')
              .eq("order_id", order);
          return orderItemPayload.map((e) => OrderItems.fromJson(e)).toList();
        });
  }

}
