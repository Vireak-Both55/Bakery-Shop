import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/auth/widgets/t_sign_up_form.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_bubble.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            TBubble(titleText: TText.signUpTitle),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: TSpace.spacePadding,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: TSpace.spaceHeader),
                  TSignUpForm(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
