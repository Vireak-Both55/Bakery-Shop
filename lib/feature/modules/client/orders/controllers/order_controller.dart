import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/order_items/order_item_service.dart';
import 'package:bakery_shop/feature/cores/services/orders/order_food_service.dart';
import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderController extends GetxController {
  final _orderFoodService = Get.find<OrderFoodService>();
  final _orderItemService = Get.find<OrderItemService>();
  final orderItems = <OrderFoods>[].obs;
  final orderItemToday = <OrderFoods>[].obs;
  final orderItemById = <OrderItems>[].obs;
  final orderItem = Rxn<OrderFoods?>();
  final isLoading = false.obs;

  StreamSubscription? _subOrderItems;
  StreamSubscription? _subOrderItemsToday;
  StreamSubscription? _subOrderFoodById;

  @override
  void onInit() {
    super.onInit();
    _listenOrderItems();
    _listenOrderItemsToday();
  }

  void _listenOrderItems() {
    isLoading.value = true;
    _subOrderItems?.cancel();
    try {
      _subOrderItems = _orderFoodService.fetchOrderItemHistory().listen((data) {
        orderItems.value = data;
        isLoading.value = false;
        log("Order Items history: ${orderItems.length} items");
      });
    } catch (e) {
      log("Error canceling previous subscription: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _listenOrderItemsToday() {
    isLoading.value = true;
    _subOrderItemsToday?.cancel();
    try {
      _subOrderItemsToday = _orderFoodService
          .fetchOrderItemHistoryToday()
          .listen((data) {
            orderItemToday.value = data;
            isLoading.value = false;
            log("Order Items today: ${orderItemToday.length} items");
          });
    } catch (e) {
      log("Error canceling previous subscription: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void orderFoodById(int? order) {
    isLoading.value = true;
    _subOrderFoodById?.cancel();
    try {
      if (order == null) {
        log("Controller order item by id error: order parameter is null.");
        return;
      }
      _subOrderFoodById = _orderItemService.fetchOrderItemById(order).listen((
        data,
      ) {
        orderItemById.assignAll(data);
        log("Controller order item by Id : $orderItemById");
      });
    } catch (e) {
      log("Controller order item by id erro : $e");
    } finally {
      isLoading.value = false;
    }
  }

  void orderFoodDetailById(int? orderId) {
    try {
      _orderFoodService.fetchOrderFoodById(orderId).listen((data) {
        orderItem.value = data;
        log("Controller order food by single Id : ${orderItem.value}");
      });
    } catch (e) {
      log("Controller order food by Id error: $e");
    }
  }

  void refreshOrderHistory() {
    _listenOrderItems();
  }

  Future<void> removeOrderHistory(int? id) async {
    try {
      final remove = await _orderFoodService.deleteFoodHistory(id);
      refreshOrderHistory();
      log("Controller order history deleted : $id");
    } catch (e) {
      log(e.toString());
    }
  }
}
