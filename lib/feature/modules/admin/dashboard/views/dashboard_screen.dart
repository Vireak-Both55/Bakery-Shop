import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_dashboard_card_categories_and_revenus.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_line_chart_food_sale.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_open_container_food_screen.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_profile_dashboard.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_today_order_card.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final autController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TProfileDashboard(),
                SizedBox(height: TSpace.spaceBetweenSection),
                Text(
                  "Good morning, Chief Baker! The ovens are preheated and ready.",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: TSpace.spaceBetweenSection),
                TDashboardCardCategoriesAndRevenus(),
                SizedBox(height: TSpace.spaceBetweenSection),
                Text(
                  "Monthly Sale",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TLineChartFoodSale(),
                SizedBox(height: TSpace.spaceBetweenSection),
                Text(
                  "Today Ordered",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(height: 300, child: TTodayOrderCard()),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: TOpenContainerFoodScreen(),
    );
  }
}
