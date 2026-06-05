import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TListViewBuilderOrderDetailHeader extends StatelessWidget {
  TListViewBuilderOrderDetailHeader({super.key});
  final _orderController = Get.find<OrderController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orderItemById = _orderController.orderItem.value;
      final isLoading = _orderController.isLoading.value;
      if (isLoading) {
        return const Center(child: TSpinkitFadingCircle());
      }
      if (orderItemById == null) {
        return const SizedBox();
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final orderItem = orderItemById;
          final dateFormat = DateFormat.yMMMMEEEEd().format(
            orderItem.orderDate!,
          );
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                orderItem.cartUser!.profiles!.username,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: TSpace.spaceText),
              Text(dateFormat, style: Theme.of(context).textTheme.bodyLarge),
              SizedBox(height: TSpace.spaceItem),
              Text(
                "-\$${orderItem.totalPrice}",
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: TSpace.spaceItem),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Bill Number: ${orderItem.billNumber}",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              SizedBox(height: TSpace.spaceItem),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Payment Method: ${orderItem.payments!.paymentTypeName}",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              SizedBox(height: TSpace.spaceItem),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Remark: ${orderItem.remark}",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          );
        },
        itemCount: 1,
      );
    });
  }
}
