import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TBubble extends StatelessWidget {
  const TBubble({super.key, required this.titleText});

  final String titleText;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -250,
      left: 0,
      right: 0,
      child: Container(
        height: 400,
        width: 200,
        decoration: BoxDecoration(
          color: TBrandColor.primary600,
          borderRadius: BorderRadius.circular(600),
        ),
        child: Padding(
          padding: const EdgeInsets.all(48),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              titleText,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
        ),
      ),
    );
  }
}
