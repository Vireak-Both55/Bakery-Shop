import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_tab_bar_food.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_all_order.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_order_today.dart';
import 'package:bakery_shop/feature/modules/admin/orders/widgets/t_tab_bar_order.dart';
import 'package:flutter/material.dart';

class OrderAdminScreen extends StatelessWidget {
  const OrderAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: Text("Customer Order"), bottom: TTabBarOrder()),
        body: TabBarView(
          children: [
            // ========================================= All Order Tab ============================================================
            SafeArea(child: TAllOrder()),
            // ========================================= Today Order Tab ============================================================
            SafeArea(child: TOrderToday()),
          ],
        ),
      ),
    );
  }
}
