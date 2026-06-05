import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/client/t_favorite_badge.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/client/t_food_duration_bage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFoodCard extends StatelessWidget {
  TFoodCard({super.key, required this.foodItem, this.action});

  final Food foodItem;
  final VoidCallback? action;
  final foodController = Get.find<FoodSaleController>();
  final cartFoodController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: action,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: TBrandColor.primary600.withOpacity(0.15),
              blurRadius: 15,
              spreadRadius: -2,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: TImageProviderHelper.imageBuilder(
                        foodItem.foodRecipes?.foodImage ?? '',
                        foodItem.foodRecipes?.foodImage ?? '',
                      ),
                    ),
                  ),
                  TFoodDurationBadge(foodItem: foodItem),
                  TFavoriteBadge(
                    foodController: foodController,
                    foodItem: foodItem,
                  ),
                ],
              ),
              const SizedBox(height: TSpace.spaceItem),
              Text(
                foodItem.foodRecipes?.foodName ?? 'Unknown Food',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: TSpace.spaceText),
              Row(
                children: [
                  Icon(
                    Icons.breakfast_dining,
                    color: TBrandColor.primary600,
                    size: 14,
                  ),
                  Text(
                    foodItem.foodRecipes?.category?.categoryName ??
                        'Unknown Category',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: TSpace.spaceItem),

              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$${foodItem.amount}",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: TBrandColor.primary600,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: IconButton(
                      onPressed: () {
                        cartFoodController.addCartFood(foodItem);
                      },
                      icon: Icon(Icons.shopping_cart, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
