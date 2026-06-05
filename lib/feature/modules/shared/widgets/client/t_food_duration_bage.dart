import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:flutter/material.dart';

class TFoodDurationBadge extends StatelessWidget {
  const TFoodDurationBadge({
    super.key,
    required this.foodItem,
  });

  final Food foodItem;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      right: 0,
      // width: 75,
      child: Container(
        width: 110,
        decoration: BoxDecoration(
          color: TBrandColor.primary600,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 5,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.timer, color: Colors.white),
              Expanded(
                child: Text(
                  foodItem
                      .foodRecipes!
                      .duration!
                      .description,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
