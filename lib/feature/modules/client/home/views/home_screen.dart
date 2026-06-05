import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/client/home/controllers/home_controller.dart';
import 'package:bakery_shop/feature/modules/client/home/widgets/t_home_banner.dart';
import 'package:bakery_shop/feature/modules/client/home/widgets/t_home_popular_food_section.dart';
import 'package:bakery_shop/feature/modules/client/home/widgets/t_profile_and_cart_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(TSpace.spacePadding),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TProfileAndCartSection(),
                SizedBox(height: TSpace.spaceBetweenSection),
                Text(
                  "Welcome back. Discover today's freshly baked selections",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: TSpace.spaceItem),
                THomeBanner(homeController: homeController),
                SizedBox(height: TSpace.spaceBetweenSection),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      TText.mostPopular,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    // Row(
                    //   children: [
                    //     Text(
                    //       TText.seeMore,
                    //       style: Theme.of(context).textTheme.headlineSmall,
                    //     ),
                    //     IconButton(
                    //       onPressed: () {
                    //         Get.toNamed(AppPage.menu);
                    //       },
                    //       icon: Icon(
                    //         Icons.arrow_right_alt,
                    //         color: TBrandColor.primary700,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
                SizedBox(height: TSpace.spaceBetween),
                THomePopularFoodSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
