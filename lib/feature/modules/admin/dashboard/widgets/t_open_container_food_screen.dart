import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/modules/admin/cuisines/bindings/cuisine_binding.dart';
import 'package:bakery_shop/feature/modules/admin/durations/bindings/duration_binding.dart';
import 'package:bakery_shop/feature/modules/admin/flavors/bindings/flavor_binding.dart';
import 'package:bakery_shop/feature/modules/admin/foods/bindings/food_binding.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/views/food_screen.dart';
import 'package:bakery_shop/feature/modules/admin/levels/bindings/level_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOpenContainerFoodScreen extends StatelessWidget {
  const TOpenContainerFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final foodController = Get.find<FoodController>();
    return OpenContainer(
      transitionDuration: const Duration(milliseconds: 500),
      transitionType: ContainerTransitionType.fadeThrough,
      openColor: TBrandColor.softWhite,
      closedColor: TBrandColor.softWhite,
      closedElevation: 6,
      openElevation: 0,
      closedShape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(56)),
      ),
      openBuilder: (context, closeContainer) {
        LevelBinding().dependencies();
        DurationBinding().dependencies();
        CuisineBinding().dependencies();
        FlavorBinding().dependencies();
        FoodBinding().dependencies();
        foodController.clear();
        return FoodScreen(onClose: closeContainer);
      },
      closedBuilder: (context, action) => SizedBox(
        width: 56,
        height: 56,
        child: FloatingActionButton(
          onPressed: action,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
