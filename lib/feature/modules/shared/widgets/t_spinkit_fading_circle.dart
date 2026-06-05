import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class TSpinkitFadingCircle extends StatelessWidget {
  const TSpinkitFadingCircle({super.key, this.itemSize});
  final double? itemSize;
  @override
  Widget build(BuildContext context) {
    return SpinKitFadingCircle(
      itemSize: itemSize,
      itemBuilder: (_, int index) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: index.isEven
                ? TBrandColor.primary600
                : TBrandColor.primary300,
          ),
        );
      },
    );
  }
}
