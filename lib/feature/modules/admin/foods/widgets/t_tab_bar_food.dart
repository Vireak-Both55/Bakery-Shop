import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:flutter/material.dart';

class TTabBarFood extends StatelessWidget implements PreferredSizeWidget {
  const TTabBarFood({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      tabs: [
        Tab(text: TText.tbfood, icon: Icon(Icons.breakfast_dining)),
        Tab(text: TText.tbFoodSale, icon: Icon(Icons.shopping_cart)),
      ],
    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

}
