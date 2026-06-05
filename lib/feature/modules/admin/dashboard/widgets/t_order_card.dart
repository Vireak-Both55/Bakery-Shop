import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TOrderCard extends StatelessWidget {
  const TOrderCard({super.key, required this.oder, this.onTap});
  final OrderFoods oder;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat.yMMMMEEEEd().format(oder.orderDate!);
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: TBrandColor.primary100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.receipt_long_rounded,
                          color: TBrandColor.primary600,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Invoice #${oder.billNumber ?? "N/A"}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                              color: Colors.grey.shade800,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            dateFormat,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(height: TSpace.spaceText),
                          Text(
                            "Order ID: ${oder.orderId}",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(height: TSpace.spaceText),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                color: TBrandColor.primary600,
                                size: 16,
                              ),
                              Text(
                                "${oder.cartUser!.profiles!.location}",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber.shade200),
                    ),
                    child: Text(
                      'PENDING',
                      style: TextStyle(
                        color: Colors.amber.shade900,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 14.0),
                child: Divider(height: 2, color: Colors.grey),
              ),
              Column(children: [
                  
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: TBrandColor.primary300,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: TImageProviderHelper.buildImage(
                            oder.cartUser!.profiles!.profileImage.toString(),
                            oder.cartUser!.profiles!.profileImage.toString(),
                            oder.cartUser!.profiles!.username,
                          ),
                        ),
                      ),
                      SizedBox(width: TSpace.spaceItem),
                      Text(
                        oder.cartUser?.profiles?.username ??
                            'Customer #${oder.cartUserId}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  Text(
                    '\$${(oder.totalPrice).toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
              SizedBox(height: TSpace.spaceBetween),
              Row(
                children: [
                  Text("REMARK:", style: Theme.of(context).textTheme.bodySmall),
                  SizedBox(height: TSpace.spaceText),
                  Text(
                    oder.remark,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
