import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:bakery_shop/feature/modules/auth/widgets/t_sign_in_form.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return Obx(() {
      if (authController.isLoading.value) {
        return Scaffold(
          body: Center(
            child: SpinKitFadingCircle(
              itemBuilder: (_, int index) {
                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: index.isEven
                        ? TBrandColor.primary600
                        : TBrandColor.primary300,
                  ),
                );
              },
            ),
          ),
        );
      }
      return Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              TBubble(titleText: TText.signInTitle),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: TSpace.spacePadding,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: TSpace.spaceHeader),
                    TSignInForm(),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
