import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/modules/client/carts/widgets/t_cart_badge.dart';
import 'package:bakery_shop/feature/modules/client/home/widgets/t_profile_home.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TProfileAndCartSection extends StatelessWidget {
  const TProfileAndCartSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TProfileHome(),
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                color: TBrandColor.primary600,
                boxShadow: [
                  BoxShadow(
                    color: TBrandColor.primary600.withOpacity(0.15),
                    blurRadius: 15,
                    spreadRadius: -2,
                    offset: const Offset(0, 8),
                  ),
                ],
                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                onPressed: () {
                  Get.toNamed(AppPage.cartClientScreen);
                },
                icon: Icon(Icons.shopping_cart, color: Colors.white),
              ),
            ),
            TCartBadge(),
          ],
        ),
      ],
    );
  }
}
