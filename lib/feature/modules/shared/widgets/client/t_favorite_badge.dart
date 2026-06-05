import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFavoriteBadge extends StatelessWidget {
  const TFavoriteBadge({
    super.key,
    required this.foodController,
    required this.foodItem,
  });

  final FoodSaleController foodController;
  final Food foodItem;
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isFav = foodController.favoriteIds.contains(
        foodItem.foodId,
      );
      return Positioned(
        right: 0,
        top: 0,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: Colors.white,
          ),
          child: IconButton(
            onPressed: () =>
                foodController.favoriteToogle(food: foodItem),
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? TBrandColor.primary600 : Colors.grey,
              size: 32,
            ),
          ),
        ),
      );
    });
  }
}
