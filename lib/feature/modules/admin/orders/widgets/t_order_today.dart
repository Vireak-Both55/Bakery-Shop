import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_today_order_card.dart';
import 'package:flutter/material.dart';

class TOrderToday extends StatelessWidget {
  const TOrderToday({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [
      TTodayOrderCard()]));
  }
}
