import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_order_detail.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_order_detail_header_admin.dart';
import 'package:flutter/material.dart';
class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, this.orderId});
  final int? orderId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Detail")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: Column(
            children: [
              TOrderDetailHeaderAdmin(),
              SizedBox(height: TSpace.spaceBetweenSection),
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  "Order Foods",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              SizedBox(height: TSpace.spaceItem),
              TOrderDetail(),
            ],
          ),
        ),
      ),
    );
  }
}

