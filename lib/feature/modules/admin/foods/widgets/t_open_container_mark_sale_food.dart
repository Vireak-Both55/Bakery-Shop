import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:bakery_shop/feature/modules/admin/foods/bindings/food_binding.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/food_sale_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOpenContainerMarkSaleFood extends StatelessWidget {
  const TOpenContainerMarkSaleFood({super.key, this.food, this.foodSale});
  final FoodRecipe? food;
  final Food? foodSale;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: TSpace.spaceItem),
      child: OpenContainer(
        transitionType: ContainerTransitionType.fadeThrough,
        transitionDuration: const Duration(milliseconds: 500),
        closedColor: Theme.of(context).cardColor,
        closedElevation: 0,
        closedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        closedBuilder: (context, action) {
          final isOnSale = foodSale?.isOnSale ?? false;
          return isOnSale
              ? Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: TBrandColor.primary600,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      "Edit Sale",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              : Icon(Icons.local_offer_outlined, color: TBrandColor.primary600);
        },

        openBuilder: (context, action) {
          Future.microtask(() {
            FoodBinding().dependencies();
            final foodSaleController = Get.find<FoodSaleController>();
            final foodController = Get.find<FoodController>();
            foodController.getFoodRecipeById(food!.foodRecipeId!);
            foodSaleController.clearSelectedFood();
            if (foodSale != null) {
              foodSaleController.getFoodById(foodSale!.foodId!);
            }
          });
          return FoodSaleScreen(foodId: food?.foodRecipeId);
        },
      ),
    );
  
  }
}
