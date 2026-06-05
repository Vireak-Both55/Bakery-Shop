import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_card_all_order.dart';
import 'package:flutter/material.dart';

class TAllOrder extends StatelessWidget {
  const TAllOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(child: Column(children: [TCardAllOrder()])),
    );
  }
}
