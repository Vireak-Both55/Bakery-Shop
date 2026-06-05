import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCartBadge extends StatelessWidget {
  TCartBadge({super.key});

  final cartController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final cartConter = cartController.cartBageCounter.value;
      return Positioned(
        top: -6,
        left: -6,
        child: Container(
          padding: const EdgeInsets.all(2),
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
          decoration: BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              cartConter > 99 ? "99+" : cartConter.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    });
  }
}
