import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:flutter/material.dart';

class TFoodDetailInfoSection extends StatelessWidget {
  const TFoodDetailInfoSection({
    super.key,
    required this.food,
  });

  final Food? food;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_fire_department,
              color: TBrandColor.primary600,
            ),
            Text(
              food!.foodRecipes!.flavors!.flavorName,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Column(
          children: [
            Icon(Icons.restaurant, color: TBrandColor.primary600),
            Text(
              food!.foodRecipes!.cuisine!.cuisineName,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Column(
          children: [
            Icon(Icons.timer, color: TBrandColor.primary600),
            Text(
              food!.foodRecipes!.duration!.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Column(
          children: [
            Icon(Icons.bar_chart, color: TBrandColor.primary600),
            Text(
              food!.foodRecipes!.level!.levelName,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }
}
