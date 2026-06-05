import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_order_client_detail.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_order_detail_client_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class OrderClientDetailScreen extends StatelessWidget {
  const OrderClientDetailScreen({super.key, this.orderId});
  final int? orderId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Order Detail'),),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TOrderDetailClientHeader(),
              SizedBox(height: TSpace.spaceBetweenSection),
              Text(
                "Order Items",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: TSpace.spaceBetween),
              TOrderClientDetail(),
            ],
          ),
        ),
      ),
    );
  }
}
