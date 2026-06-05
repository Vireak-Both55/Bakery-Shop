import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/client/orders/views/order_client_detail_screen.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_card_history_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TOpenContainerOrderDetailHistory extends StatelessWidget {
  const TOpenContainerOrderDetailHistory({
    super.key,
    this.orderId,
    required this.orderFood,
  });
  final int? orderId;
  final OrderFoods orderFood;
  @override
  Widget build(BuildContext context) {
    return OpenContainer(
      transitionDuration: const Duration(milliseconds: 500),
      openColor: Theme.of(context).scaffoldBackgroundColor,
      closedColor: Colors.transparent,
      closedElevation: 0,
      closedBuilder: (context, action) {
        final orderFoodController = Get.find<OrderController>();
        return TCardHistoryOrder(
          orderItem: orderFood,
          onTap: action,
          orderFoodController: orderFoodController,
        );
      },
      openBuilder: (context, closeContainer) {
        Future.microtask(() {
          final orderFoodController = Get.find<OrderController>();
          orderFoodController.orderFoodById(orderId);
          orderFoodController.orderFoodDetailById(orderId);
        });
        return OrderClientDetailScreen(orderId: orderId);
      },
    );
  }
}
