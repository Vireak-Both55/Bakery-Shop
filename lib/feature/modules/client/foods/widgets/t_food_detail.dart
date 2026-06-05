import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/client/foods/widgets/t_food_detail_info_section.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/client/t_favorite_badge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFoodDetail extends StatelessWidget {
  TFoodDetail({super.key, required this.food});
  final Food? food;
  final foodController = Get.find<FoodSaleController>();
  final cartFoodController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(TSpace.spacePadding),
        child: Column(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TImageProviderHelper.imageBuilder(
                          food!.foodRecipes!.foodImage,
                          food!.foodRecipes!.foodImage,
                        ),
                      ),
                      TFavoriteBadge(
                        foodController: foodController,
                        foodItem: food!,
                      ),
                    ],
                  ),
                  SizedBox(height: TSpace.spaceBetween),
                  Text(
                    food!.foodRecipes!.foodName,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: TSpace.spaceItem),
                  Row(
                    children: [
                      Icon(
                        Icons.breakfast_dining,
                        color: TBrandColor.primary600,
                      ),
                      Text(
                        food!.foodRecipes!.category!.categoryName,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  SizedBox(height: TSpace.spaceItem),
                  Text(
                    food!.foodRecipes!.description!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: TSpace.spaceBetween),
                  Text(
                    TText.foodInfo,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: TSpace.spaceBetween),
                  TFoodDetailInfoSection(food: food),
                  SizedBox(height: TSpace.spaceBetweenSection),
                ],
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  cartFoodController.addCartFood(food!);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.shopping_cart), Text("Add To Cart")],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
