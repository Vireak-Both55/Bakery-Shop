import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCartListView extends StatelessWidget {
  TCartListView({super.key});
  final cartController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final cartFood = cartController.cartList;
      if (cartController.isLoading.value) {
        return Center(child: TSpinkitFadingCircle());
      }
      if (cartFood.isEmpty) {
        return Center(child: Text("Add Food to Cart"));
      }
      return SizedBox(
        height: 250,
        child: ListView.builder(
          itemCount: cartFood.length,
          itemBuilder: (context, index) {
            final foodItem = cartFood[index];
            return Card(
              elevation: 20,
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: 60,
                        height: 60,
                        child: TImageProviderHelper.imageBuilder(
                          foodItem.foods!.foodRecipes!.foodImage,
                          foodItem.foods!.foodRecipes!.foodImage,
                        ),
                      ),
                    ),
                    const SizedBox(width: TSpace.spaceItem),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            foodItem.foods!.foodRecipes!.foodName,
                            style: Theme.of(context).textTheme.headlineSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            foodItem.foods!.foodRecipes!.category!.categoryName,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${foodItem.foods!.amount} ${foodItem.foods!.currencies!.currencyName}",
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),

                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            cartController.removCartFood(foodItem);
                          },
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                                size: 14,
                              ),
                              SizedBox(width: 2),
                              Text(
                                "Remove",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10), // Precise spacing control
                        // Quantity Selector
                        Container(
                          width: 90, // Slightly narrower
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: TBrandColor.whiteSmoke,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.red,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    cartController.decreaseQuantity(foodItem);
                                  },
                                  icon: Icon(
                                    Icons.remove,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                              Text(
                                foodItem.quantity.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.green,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    cartController.increaceQuantity(foodItem);
                                  },
                                  icon: Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
