import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:flutter/material.dart';

class TInfoFoodDishIcon extends StatelessWidget {
  const TInfoFoodDishIcon({super.key, required this.food});

  final FoodRecipe food;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.restaurant, color: TBrandColor.primary600),
            Text(food.cuisine?.cuisineName ?? "-"),
          ],
        ),
        Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.bar_chart, color: TBrandColor.primary600),
            Text(food.level?.levelName ?? "-"),
          ],
        ),
        Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.local_fire_department, color: TBrandColor.primary600),
            Text(food.flavors?.flavorName ?? "-"),
          ],
        ),
        Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.timer, color: TBrandColor.primary600),
            Text("${food.duration?.durationInMin.toString() ?? "-"} min"),
          ],
        ),
      ],
    );
  }
}
