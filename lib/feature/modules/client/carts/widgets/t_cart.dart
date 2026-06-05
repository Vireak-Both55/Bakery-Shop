import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/carts/widgets/t_cart_calculate_total.dart';
import 'package:bakery_shop/feature/modules/client/carts/widgets/t_delivery_to_section.dart';
import 'package:bakery_shop/feature/modules/client/carts/widgets/t_payment_section.dart';
import 'package:bakery_shop/feature/modules/client/home/widgets/t_cart_list_view.dart';
import 'package:flutter/material.dart';

class TCart extends StatelessWidget {
  const TCart({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(TSpace.spacePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: TSpace.spaceBetween),
            TCartListView(),
            SizedBox(height: TSpace.spaceItem),
            TCartCalculateTotal(),
            SizedBox(height: TSpace.spaceBetweenSection),
            Text(
              "Delivery To:",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: TSpace.spaceBetween),
            TDeliveryToSection(),
            SizedBox(height: TSpace.spaceBetweenSection),
            Text("Payment:", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: TSpace.spaceBetween),
            TPaymentSection(),
            // SizedBox(height: TSpace.spaceBetweenSection),
            // SizedBox(
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     onPressed: () {

            //     },
            //     child: Text("Order Now"),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
