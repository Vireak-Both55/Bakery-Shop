import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_open_container_order_detail.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TTodayOrderCard extends StatelessWidget {
  TTodayOrderCard({super.key});
  final orderFoodController = Get.find<OrderFoodController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orderFood = orderFoodController.orderFooodTodayList.value;
      if (orderFood.isEmpty) {
        return const Center(child: Text('No orders received today yet.'));
      }
      return ListView.builder(
        shrinkWrap: true,
        itemCount: orderFood.length,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          final oder = orderFood[index];
          return TOpenContainerOrderDetail(
            orderFood: oder,
            orderId: oder.orderId,
          );
        },
      );
    });
  }
}
