import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/view_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_open_container_edit_food_recipe.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_open_container_mark_sale_food.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TListViewBuilderFoods extends StatelessWidget {
  const TListViewBuilderFoods({super.key});

  @override
  Widget build(BuildContext context) {
    final viewFoodRecipe = Get.find<ViewFoodController>();
    // final foodSaleController = Get.find<FoodSaleController>();
    // final foodSale = foodSaleController.food.value;
    final foodRecipes = viewFoodRecipe.foodRecipes;
    return Obx(() {
      if (viewFoodRecipe.foodRecipes.isEmpty) {
        return Center(child: Text(TText.foodNotFound));
      }

      if (viewFoodRecipe.isLoading.value) {
        return const Center(child: TSpinkitFadingCircle());
      }

      return GridView.builder(
        itemCount: foodRecipes.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
          childAspectRatio: 0.65,
        ),
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final food = foodRecipes[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(TSpace.spacePaddingCard),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 100,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: TBrandColor.softWhite,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: TImageProviderHelper.imageBuilder(
                        food.foodImage,
                        food.foodImage,
                      ),
                    ),
                  ),

                  SizedBox(height: TSpace.spaceItem),

                  Text(
                    food.foodName,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Text(
                    food.category?.categoryName ?? "General",
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  SizedBox(height: TSpace.spaceText),
                  Expanded(
                    child: Text(
                      food.description.toString(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),

                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          viewFoodRecipe.deleteFoodRecipe(food);
                        },
                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),

                      TOpenContainerEditFoodRecipe(food: food),
                      TOpenContainerMarkSaleFood(food: food),
                    ],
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
