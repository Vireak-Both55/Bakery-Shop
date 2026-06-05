import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_order_card.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/orders/views/order_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOpenContainerOrderDetail extends StatelessWidget {
  const TOpenContainerOrderDetail({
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
        return TOrderCard(oder: orderFood, onTap: action);
      },
      openBuilder: (context, closeContainer) {
        Future.microtask(() {
          final orderFoodController = Get.find<OrderFoodController>();
          orderFoodController.orderFoodById(orderId);
          orderFoodController.orderFoodDetailByIds(orderId);
        });
        return OrderDetailScreen(orderId: orderId);
      },
    );
  }
}
