import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/client/foods/controllers/food_client_controller.dart';
import 'package:bakery_shop/feature/modules/client/foods/widgets/t_open_container_detail_food_client.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFoodClient extends StatelessWidget {
  TFoodClient({super.key});
  final foodClientController = Get.find<FoodClientController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final foodClient = foodClientController.foodList
          .where((food) => food.isOnSale == true)
          .toList();

      if (foodClientController.isLoading.value) {
        return Center(child: TSpinkitFadingCircle());
      }

      if (foodClient.isEmpty) {
        return Center(child: Text(TText.clientFoodNotFound));
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: foodClient.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 2,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final foodItem = foodClient[index];
          return TOpenContainerDetailFoodClient(foodId: foodItem);
        },
      );
    });
  }
}
