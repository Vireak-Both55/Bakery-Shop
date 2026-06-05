import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/orders/widgets/t_list_view_builder_order_detail_header.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class TOrderDetailClientHeader extends StatelessWidget {
  const TOrderDetailClientHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: TBrandColor.primary200,
            ),
            child: LottieBuilder.asset("assets/lottie/history order.json"),
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          TListViewBuilderOrderDetailHeader(),
          SizedBox(height: TSpace.spaceBetweenSection),
          
        ],
      ),
    );
  }
}
