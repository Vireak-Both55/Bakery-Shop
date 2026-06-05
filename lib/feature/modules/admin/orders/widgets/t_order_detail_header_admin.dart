import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TOrderDetailHeaderAdmin extends StatelessWidget {
  TOrderDetailHeaderAdmin({super.key});
  final _orderFoodController = Get.find<OrderFoodController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoading = _orderFoodController.isLoading.value;
      final orderFood = _orderFoodController.orderFoodDetailById.value;

      if (orderFood == null) {
        return Center(child: Text("Something went wrong..."));
      }

      if (isLoading) {
        return Center(child: TSpinkitFadingCircle());
      }
      return SizedBox(
        height: 450,
        child: ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          itemCount: 1,
          itemBuilder: (context, index) {
            final dateFormat = DateFormat.yMMMMEEEEd().format(
              orderFood.orderDate!,
            );
            return Column(
              children: [
                CircleAvatar(
                  backgroundColor: TBrandColor.primary600,
                  radius: 64,
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(64),
                    child: TImageProviderHelper.buildImage(
                      orderFood.cartUser!.profiles!.profileImage.toString(),
                      orderFood.cartUser!.profiles!.profileImage.toString(),
                      orderFood.cartUser!.profiles!.username,
                    ),
                  ),
                ),
                SizedBox(height: TSpace.spaceBetweenSection),
                Text(
                  orderFood.cartUser!.profiles!.username,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: TSpace.spaceBetween),
                Text(dateFormat, style: Theme.of(context).textTheme.bodyLarge),
                SizedBox(height: TSpace.spaceBetween),
                Text(
                  "-\$${orderFood.totalPrice}",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                SizedBox(height: TSpace.spaceBetween),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 24,
                      color: TBrandColor.primary600,
                    ),
                    SizedBox(height: TSpace.spaceText),
                    Text(
                      "${orderFood.cartUser!.profiles!.location}",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
                SizedBox(height: TSpace.spaceItem),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.receipt_long,
                      size: 24,
                      color: TBrandColor.primary600,
                    ),
                    SizedBox(height: TSpace.spaceText),
                    Text(
                      "${orderFood.billNumber}",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
                SizedBox(height: TSpace.spaceItem),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text(
                    "Payment Method: ${orderFood.payments!.paymentTypeName}",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                SizedBox(height: TSpace.spaceItem),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text(
                    "Phone Number: ${orderFood.cartUser!.profiles!.phoneNumber}",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                SizedBox(height: TSpace.spaceItem),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Text(
                    "Remark: ${orderFood.remark}",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            );
          },
        ),
      );
    });
  }
}
