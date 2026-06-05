import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCategoriesCard extends StatelessWidget {
  TCategoriesCard({super.key});
  final catecontroller = Get.find<CategoryController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final countCategory = catecontroller.countCategories.value;
      return Expanded(
        child: Container(
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: TBrandColor.primary500,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(TSpace.spacePadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Icon(Icons.category_rounded, size: 44, color: Colors.white),
                Text(
                  "$countCategory",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Text(
                  "Categories Total",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
