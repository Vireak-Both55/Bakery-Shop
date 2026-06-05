import 'package:animations/animations.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/modules/shared/layouts/controllers/main_layout_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainLayoutController>();
    return Obx(() {
      if (controller.isLoading.value) {
        return Scaffold(body: Center(child: TSpinkitFadingCircle()));
      }
      return Scaffold(
        body: PageTransitionSwitcher(
          duration: Duration(milliseconds: 400),
          transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
            return FadeThroughTransition(
              child: child,
              animation: primaryAnimation,
              secondaryAnimation: secondaryAnimation,
            );
          },
          child: controller.currentScreen,
        ),
        bottomNavigationBar: CurvedNavigationBar(
          // type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          buttonBackgroundColor: TBrandColor.primary700,
          color: TBrandColor.primary500,
          index: controller.currentIndex.value,
          items: controller.navItem,
          onTap: controller.changeTab,
          animationCurve: Curves.easeInOut,
          animationDuration: Duration(milliseconds: 300),
        ),
      );
    });
  }
}
