import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TRevenusCard extends StatelessWidget {
  TRevenusCard({super.key});
  final orderFoodController = Get.find<OrderFoodController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orderSumAmoutToday = orderFoodController.saleToday.value;

      return Expanded(
        child: Container(
          height: 160,
          decoration: BoxDecoration(
            color: TBrandColor.primary500,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(TSpace.spacePadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today Sale",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Icon(Icons.trending_up_rounded, size: 44, color: Colors.white),
                Text(
                  "${orderSumAmoutToday.toStringAsFixed(2)} \$",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Text(
                  "Sale Total",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
