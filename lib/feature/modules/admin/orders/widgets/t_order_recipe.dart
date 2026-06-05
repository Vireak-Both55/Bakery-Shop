import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class TOrderRecipe extends StatelessWidget {
  final int? orderId;
  final orderFoodController = Get.find<OrderFoodController>();
  TOrderRecipe({super.key, this.orderId}) {
    if (orderId != null) {
      orderFoodController.orderFoodById(orderId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final orderFood = orderFoodController.orderItemById;
      final order = orderFood
          .where((item) => item.foodOrder?.orderId == orderId)
          .toList();
      if (order.isEmpty) {
        return const Center(
          child: Padding(
            key: ValueKey("loading_order"),
            padding: EdgeInsets.all(40.0),
            child: TSpinkitFadingCircle(),
          ),
        );
      }
      final firstOrderItem = order.first.foodOrder;
      final profile = firstOrderItem?.cartUser?.profiles;
      final orderDate = firstOrderItem?.orderDate;

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 120,
            width: 120,
            child: LottieBuilder.asset(
              key: ValueKey("successful_payment_$orderId"),
              "assets/lottie/successful_payment.json",
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          Text(
            "Successfully!",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: TBrandColor.primary700.withOpacity(0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "RECEIPT NUMBER",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[400],
                            ),
                          ),
                          const SizedBox(height: TSpace.spaceItem),
                          Text(
                            "#$orderId",
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: TBrandColor.primary50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            SizedBox(
                              width: 8,
                              height: 8,
                              child: CircularProgressIndicator(
                                strokeWidth: 1.5,
                                color: TBrandColor.primary600,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Baking",
                              style: TextStyle(
                                color: TBrandColor.primary600,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "ORDER DATE:",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: TSpace.spaceItem),
                      Text(
                        orderDate != null
                            ? "${orderDate.day}/${orderDate.month}/${orderDate.year}"
                            : "N/A",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "PAYER NAME:",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: TSpace.spaceItem),
                      Text(
                        profile?.username ?? "Guest Customer",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: order.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: TSpace.spaceItem),
                    itemBuilder: (context, index) {
                      final item = order[index];
                      final qty = item.quantity ?? 0;
                      final price = item.unitPrice ?? 0.0;
                      final itemName =
                          item.foods?.foodRecipes?.foodName ?? "Unknown Item";

                      return Row(
                        children: [
                          Text(
                            "${qty}x",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: TBrandColor.primary600,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              itemName,
                              style: const TextStyle(
                                color: TBrandColor.primary700,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            "\$${(price * qty).toStringAsFixed(2)}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 1,
                  indent: 20,
                  endIndent: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(TSpace.spacePadding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Grand Total",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),
                      Text(
                        "\$${order.fold<double>(0.0, (sum, item) => sum + ((item.unitPrice) * (item.quantity))).toStringAsFixed(2)}",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          // SizedBox(
          //   width: double.infinity,
          //   child: ElevatedButton(
          //     onPressed: () => Get.offNamed(AppPage.menu),
          //     child: const Text(
          //       "Back To Home",
          //       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          //     ),
          //   ),
          // ),
          SizedBox(height: TSpace.spaceBetween),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                orderFoodController.downloadAndOpenRecipePDF(
                  orderItems: order,
                  orderId: orderId,
                  payerName: profile?.username,
                );
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.download, color: TBrandColor.primary600),
                  SizedBox(width: TSpace.spaceItem),
                  Text("Download Receipt"),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
