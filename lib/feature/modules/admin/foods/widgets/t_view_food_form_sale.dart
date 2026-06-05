import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/view_food_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_filter_chip.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_input_form_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TViewFoodFormSale extends StatelessWidget {
  TViewFoodFormSale({super.key});
  final _cateController = Get.find<CategoryController>();
  final _foodSaleController = Get.find<FoodSaleController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final categories = _cateController.categories;
      final selectedId = _foodSaleController.selectedCategoryId.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TInputTextFormField(
            maxLines: 1,
            hintText: TText.plSearchFood,
            onChange: (value) => _foodSaleController.updateSearch(value),
          ),
          const SizedBox(height: TSpace.spaceItem),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              TFilterChip(
                label: "All",
                isSelected: selectedId == null,
                onSelect: (_) => _foodSaleController.setSelectCategoryId(null),
              ),
              ...categories.map((cat) {
                return TFilterChip(
                  label: cat.categoryName,
                  isSelected: selectedId == cat.categoryId,
                  onSelect: (_) =>
                      _foodSaleController.setSelectCategoryId(cat.categoryId),
                );
              }),
            ],
          ),
        ],
      );
    });
  }
}
