import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_food_sale_list_view.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_list_view_builder_foods.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_tab_bar_food.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_view_food_form.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_view_food_form_sale.dart';
import 'package:flutter/material.dart';

class ViewFoodScreen extends StatelessWidget {
  const ViewFoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: Text(TText.yourFoodDish), bottom: TTabBarFood()),
        body: TabBarView(
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(TSpace.spacePadding),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TText.youCanSearchFilterFood,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      SizedBox(height: TSpace.spaceBetweenSection),
                      TViewFoodForm(),
                      SizedBox(height: TSpace.spaceBetweenSection),
                      TListViewBuilderFoods(),
                    ],
                  ),
                ),
              ),
            ),

            // =================================================== Food Sale Tab ============================================================
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(TSpace.spacePadding),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TText.youCanSearchFilterFood,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      SizedBox(height: TSpace.spaceBetweenSection),
                      TViewFoodFormSale(),
                      SizedBox(height: TSpace.spaceBetweenSection),
                      TFoodSaleListView(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
