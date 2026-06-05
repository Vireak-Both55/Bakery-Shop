import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_open_container_order_detail_history.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TOrderTodayListBuilder extends StatelessWidget {
  TOrderTodayListBuilder({super.key});
  final _orderController = Get.find<OrderController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoading = _orderController.isLoading.value;
      if (isLoading) {
        return Center(child: TSpinkitFadingCircle());
      }
      if (_orderController.orderItemToday.isEmpty) {
        return Center(child: Text("No order today found"));
      } 
      return Expanded(
        child: ListView.builder(
          itemCount: _orderController.orderItemToday.length,
          itemBuilder: (context, index) {
            final orderItem = _orderController.orderItemToday[index];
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
