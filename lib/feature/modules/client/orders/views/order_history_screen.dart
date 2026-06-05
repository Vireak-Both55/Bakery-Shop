import 'package:bakery_shop/feature/modules/client/orders/widgets/t_order_history_list_builder.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_order_today_list_builder.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_tab_bar_order_history.dart';
import 'package:flutter/material.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Order History"),
          bottom: TTabBarOrderHistory(),
        ),
        body: TabBarView(
          children: [
            // ========================================= All Order Tab ============================================================
            SafeArea(child: Column(children: [TOrderHistoryListBuilder()])),
            // ========================================= Today Orders Tab ============================================================
            SafeArea(child: Column(children: [TOrderTodayListBuilder()])),
          ],
        ),
      ),
    );
  }
}
