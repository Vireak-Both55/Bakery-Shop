import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:bakery_shop/feature/modules/admin/foods/bindings/food_binding.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/food_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOpenContainerEditFoodRecipe extends StatelessWidget {
  const TOpenContainerEditFoodRecipe({super.key, required this.food});
  final FoodRecipe food;

  @override
  Widget build(BuildContext context) {
    return OpenContainer(
      transitionDuration: const Duration(milliseconds: 500),
      openColor: Theme.of(context).scaffoldBackgroundColor,
      closedColor: Colors.transparent,
      closedElevation: 0,
      closedBuilder: (context, action) => IconButton(
        onPressed: action,
        icon: const Icon(Icons.edit, color: Colors.blue),
      ),
      openBuilder: (context, closeContainer) {
        Future.microtask(() {
          FoodBinding().dependencies();
          final foodController = Get.find<FoodController>();
          foodController.loadEditFoodRecipePayload(food);
        });
        return FoodScreen(
          onClose: closeContainer,
          foodRecipeId: food.foodRecipeId,
        );
      },
    );
  }
}
