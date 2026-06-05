import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/client/favorites/controllers/favorite_controller.dart';
import 'package:bakery_shop/feature/modules/client/foods/widgets/t_open_container_detail_food_client.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFavoriteFood extends StatelessWidget {
  TFavoriteFood({super.key});
  final favoriteController = Get.find<FavoriteController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final favorites = favoriteController.foodList
          .where((food) => food.isFavorite == true)
          .toList();

      if (favoriteController.isLoading.value) {
        return const Center(child: TSpinkitFadingCircle());
      }

      if (favorites.isEmpty) {
        return const Center(child: Text(TText.noFavorItesFound));
      }

      return SingleChildScrollView(
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: favorites.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final foodItem = favorites[index];
            return TOpenContainerDetailFoodClient(foodId: foodItem);
          },
        ),
      );
    });
  }
}
