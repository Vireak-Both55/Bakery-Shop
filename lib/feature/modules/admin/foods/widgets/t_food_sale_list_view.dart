import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/view_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_open_container_mark_sale_food.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFoodSaleListView extends StatelessWidget {
  const TFoodSaleListView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewFoodRecipe = Get.find<ViewFoodController>();
    final foodSaleController = Get.find<FoodSaleController>();
    // final foodRecipes = viewFoodRecipe.foodRecipes;
    return Obx(() {
      if (viewFoodRecipe.foodRecipes.isEmpty) {
        return Center(child: Text(TText.foodNotFound));
      }

      if (viewFoodRecipe.isLoading.value) {
        return const Center(child: TSpinkitFadingCircle());
      }
      final foodSale = foodSaleController.foodList;
      if (foodSale.isEmpty) {
        return Center(child: Text("No food items on sale"));
      }
      return ListView.builder(
        itemCount: foodSale.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final food = foodSale[index];
          return Card(
            margin: const EdgeInsets.only(
              bottom: TSpace.spaceItem,
            ), // Added margin for spacing between cards
            child: Padding(
              padding: const EdgeInsets.all(TSpace.spacePaddingCard),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height:
                        150, // Increased height for better visibility in list format
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: TBrandColor.softWhite,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: TImageProviderHelper.imageBuilder(
                        food.foodRecipes!.foodImage,
                        food.foodRecipes!.foodImage,
                      ),
                    ),
                  ),
                  const SizedBox(height: TSpace.spaceItem),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            food.foodRecipes!.foodName,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          Text(
                            food.foodRecipes!.category?.categoryName ??
                                "General",
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                      Text(
                        "${food.amount} ${food.currencies?.currencyName ?? ""}",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),

                  const SizedBox(height: TSpace.spaceText),
                  Text(
                    food.foodRecipes!.description.toString(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: TSpace.spaceItem),

                  SizedBox(
                    width: double.infinity,
                    child: TOpenContainerMarkSaleFood(
                      food: food.foodRecipes!,
                      foodSale: food,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
