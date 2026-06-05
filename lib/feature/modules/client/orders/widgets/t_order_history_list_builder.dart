import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_card_history_order.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_open_container_order_detail_history.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOrderHistoryListBuilder extends StatelessWidget {
  TOrderHistoryListBuilder({super.key});
  final _orderController = Get.find<OrderController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoading = _orderController.isLoading.value;
      if (isLoading) {
        return const Center(child: TSpinkitFadingCircle());
      }
      if (_orderController.orderItems.isEmpty) {
        return const Center(child: Text("No order history found"));
      }
      return Expanded(
        child: ListView.builder(
          itemCount: _orderController.orderItems.length,
          itemBuilder: (context, index) {
            final orderItem = _orderController.orderItems[index];
            return TOpenContainerOrderDetailHistory(
              orderId: orderItem.orderId,
              orderFood: orderItem,
            );
          },
        ),
      );
    });
  }
}
