import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_order_recipe.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class OrderRecipeScreen extends StatelessWidget {
  const OrderRecipeScreen({super.key, this.orderId});
  final int? orderId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Recipe")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [TOrderRecipe(orderId: orderId)],
            ),
          ),
        ),
      ),
    );
  }
}
