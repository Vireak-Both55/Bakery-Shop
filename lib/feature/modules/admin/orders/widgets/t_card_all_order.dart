import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_open_container_order_detail.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCardAllOrder extends StatelessWidget {
  TCardAllOrder({super.key});
  final orderFoodController = Get.find<OrderFoodController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoading = orderFoodController.isLoading.value;
      final orderFoodList = orderFoodController.orderFoodList;

      if (isLoading) {
        return const Center(child: TSpinkitFadingCircle());
      }

      if (orderFoodList.isEmpty) {
        return const Center(child: Text("Customer Order Not Found"));
      }

      return SizedBox(
        height: 1000,
        child: ListView.builder(
          itemCount: orderFoodList.length,
          itemBuilder: (context, index) {
            final orderFood = orderFoodList[index];
            return TOpenContainerOrderDetail(
              orderFood: orderFood,
              orderId: orderFood.orderId,
            );
          },
        ),
      );
    });
  }
}
