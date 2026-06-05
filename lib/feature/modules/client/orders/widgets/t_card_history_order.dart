import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/client/orders/controllers/order_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_awesome_dialog.dart';
import 'package:flutter/material.dart';

class TCardHistoryOrder extends StatelessWidget {
  const TCardHistoryOrder({
    super.key,
    required this.orderItem,
    this.onTap,
    this.orderFoodController,
  });

  final OrderFoods orderItem;
  final VoidCallback? onTap;
  final OrderController? orderFoodController;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          height: 64,
          width: 64,
          decoration: BoxDecoration(
            color: TBrandColor.primary200,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.receipt_long, color: TBrandColor.primary500),
        ),
        title: Text("Order #${orderItem.orderId} - ${orderItem.billNumber}"),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Details of order #${orderItem.orderId}"),
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 14,
                  color: TBrandColor.primary500,
                ),
                SizedBox(width: TSpace.spaceText),
                Text(
                  "Order Date:  ${orderItem.orderDate!.day}/${orderItem.orderDate!.month}/${orderItem.orderDate!.year}",
                ),
              ],
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Amount: \$${orderItem.totalPrice.toStringAsFixed(2)}",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                IconButton(
                  onPressed: () {
                    TAwesomeDialog.confirmationDeleteOrderHistoryDialog(
                      context: context,
                      name: orderItem.orderId.toString(),
                      title: "Delete History Order",
                      onConfirm: () {
                        orderFoodController!.removeOrderHistory(
                          orderItem.orderId,
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.delete, color: TBrandColor.primary500),
                ),
              ],
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
