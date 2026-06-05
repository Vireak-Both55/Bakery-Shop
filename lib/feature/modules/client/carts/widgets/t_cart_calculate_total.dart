import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCartCalculateTotal extends StatelessWidget {
  TCartCalculateTotal({super.key});
  final cartController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final subTtotal = cartController.subTotal.value;
      final grantTotal = cartController.grantTotal.value;
      final grantTotalReil = cartController.grantTotalReil.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("SubTotal:", style: Theme.of(context).textTheme.bodyLarge),
              Text(
                "${subTtotal.toDouble()} USD",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
          SizedBox(height: TSpace.spaceItem),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Delivery:", style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
          SizedBox(height: TSpace.spaceItem),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Grant Total:",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "${grantTotal.toDouble()} USD",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    WidgetSpan(
                      child: Transform.translate(
                        offset: const Offset(0, -8),
                        child: Text(
                          "/ ${grantTotalReil.toDouble()}៛",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
