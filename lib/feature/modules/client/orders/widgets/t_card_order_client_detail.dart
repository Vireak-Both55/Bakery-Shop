import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';
import 'package:flutter/material.dart';

class TCardOrderClientDetail extends StatelessWidget {
  const TCardOrderClientDetail({
    super.key,
    required this.orderItem,
  });

  final OrderItems orderItem;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(shape: BoxShape.circle),
          child: TImageProviderHelper.imageBuilder(
            orderItem.foods!.foodRecipes!.foodImage,
            orderItem.foods!.foodRecipes!.foodImage,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: TBrandColor.primary200,
                shape: BoxShape.circle,
              ),
              child: Text(
                "x${orderItem.quantity}",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
    
            Text(
              "\$${(orderItem.unitPrice).toStringAsFixed(2)}",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            
          ],
        ),
        title: Text(orderItem.foods!.foodRecipes!.foodName),
      ),
    );
  }
}
