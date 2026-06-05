import 'package:flutter/material.dart';

class TTabBarOrderHistory extends StatelessWidget implements PreferredSizeWidget{
  const TTabBarOrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      tabs: [
        Tab(text: "All Orders", icon: Icon(Icons.history)),
        Tab(text: "Today Orders", icon: Icon(Icons.today)),
      ],
    );
  }
    @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

}