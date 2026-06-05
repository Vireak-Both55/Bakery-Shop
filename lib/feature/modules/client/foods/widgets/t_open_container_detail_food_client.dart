import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/client/foods/view/food_detail_screen.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/client/t_food_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOpenContainerDetailFoodClient extends StatelessWidget {
  const TOpenContainerDetailFoodClient({super.key, this.foodId});
  final Food? foodId;
  @override
  Widget build(BuildContext context) {
    return OpenContainer(
      transitionDuration: const Duration(milliseconds: 500),
      transitionType: ContainerTransitionType.fadeThrough,
      closedElevation: 0,
      openElevation: 0,
      closedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      closedColor: Colors.transparent,
      openBuilder: (context, closeContainer) {
        Future.microtask(() {
          final foodSaleController = Get.find<FoodSaleController>();
          foodSaleController.getFoodById(foodId!.foodId!);
        });
        return FoodDetailScreen(food: foodId);
      },
      closedBuilder: (context, action) {
        return TFoodCard(foodItem: foodId!, action: action);
      },
    );
  }
}
