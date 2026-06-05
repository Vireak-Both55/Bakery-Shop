import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/client/foods/widgets/t_open_container_detail_food_client.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class THomePopularFoodSection extends StatelessWidget {
  THomePopularFoodSection({super.key});

  final foodSaleController = Get.find<FoodSaleController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final foodList = foodSaleController.foodList;

      if (foodList.isEmpty) {
        return const Center(child: TSpinkitFadingCircle());
      }

      return SizedBox(
        height: 275,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: foodList.length,
          itemBuilder: (context, index) {
            final foodItem = foodList[index];
            if (foodItem.isOnSale == false) {
              return const SizedBox.shrink();
            }
            return TOpenContainerDetailFoodClient(foodId: foodItem);
          },
        ),
      );
    });
  }
}
