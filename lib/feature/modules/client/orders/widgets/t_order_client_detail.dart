import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_card_order_client_detail.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOrderClientDetail extends StatelessWidget {
  TOrderClientDetail({super.key});
  final _orderController = Get.find<OrderController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orderItemById = _orderController.orderItemById;
      final isLoading = _orderController.isLoading.value;
      if (isLoading) {
        return const Center(child: TSpinkitFadingCircle());
      }
      if (orderItemById.isEmpty) {
        return const Center(child: Text("No order detail found"));
      }
      return Column(
        children: [
          SizedBox(
            height: 200,
            child: ListView.builder(
              itemBuilder: (context, index) {
                final orderItem = orderItemById[index];
                return Column(
                  children: [TCardOrderClientDetail(orderItem: orderItem)],
                );
              },
              itemCount: orderItemById.length,
            ),
          ),
        ],
      );
    });
  }
}
