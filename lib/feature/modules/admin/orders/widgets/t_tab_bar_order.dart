import 'package:flutter/material.dart';

class TTabBarOrder extends StatelessWidget implements PreferredSizeWidget {
  const TTabBarOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      tabs: [
        Tab(text: "All Orders", icon: Icon(Icons.receipt_long)),
        Tab(text: "Today Orders", icon: Icon(Icons.today)),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
