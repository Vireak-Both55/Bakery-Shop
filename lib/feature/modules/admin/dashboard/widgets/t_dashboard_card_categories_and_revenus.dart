import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_categories_card.dart';
import 'package:bakery_shop/feature/modules/admin/dashboard/widgets/t_revenus_card.dart';
import 'package:flutter/material.dart';

class TDashboardCardCategoriesAndRevenus extends StatelessWidget {
  const TDashboardCardCategoriesAndRevenus({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        spacing: TSpace.spaceItem,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [TCategoriesCard(), TRevenusCard()],
      ),
    );
  }
}
