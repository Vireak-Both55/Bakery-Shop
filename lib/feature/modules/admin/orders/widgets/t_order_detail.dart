import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TOrderDetail extends StatelessWidget {
  TOrderDetail({super.key});

  final orderFoodController = Get.find<OrderFoodController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orderFoodItems = orderFoodController.orderItemById;
      final isLoading = orderFoodController.isLoading.value;

      if (isLoading) {
        return Center(child: TSpinkitFadingCircle());
      }

      if (orderFoodItems.isEmpty) {
        return const Center(child: Text('Sorry Something went wrong.'));
      }
      return ListView.builder(
        shrinkWrap: true,
        itemCount: orderFoodItems.length,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          final item = orderFoodItems[index];
          final username =
              item.foodOrder?.cartUser?.profiles?.username ?? 'Guest Customer';
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: TImageProviderHelper.imageBuilder(
                  item.foods!.foodRecipes!.foodImage,
                  item.foods!.foodRecipes!.foodImage,
                ),
              ),
              trailing: SizedBox(
                width: 110,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "\$${(item.unitPrice).toStringAsFixed(2)}",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    SizedBox(height: TSpace.spaceItem),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.amber.shade200,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        " x${item.quantity}",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              title: Text(
                item.foods?.foodRecipes?.foodName ?? 'Unknown Product',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          );
        },
      );
    });
  }
}
