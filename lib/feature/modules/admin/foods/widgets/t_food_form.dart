import 'dart:developer';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/cores/validators/validator.dart';
import 'package:bakery_shop/feature/cores/validators/validator_builder.dart';
import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:bakery_shop/feature/modules/admin/cuisines/controllers/cuisine_controller.dart';
import 'package:bakery_shop/feature/modules/admin/durations/controllers/duration_controller.dart';
import 'package:bakery_shop/feature/modules/admin/flavors/controllers/flavor_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/levels/controllers/level_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_choice_chip.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_input_form_field.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFoodForm extends StatelessWidget {
  TFoodForm({super.key, this.foodRecipeId});
  final int? foodRecipeId;
  final _formKey = GlobalKey<FormState>();
  final _foodController = Get.find<FoodController>();
  @override
  Widget build(BuildContext context) {
    final cateController = Get.find<CategoryController>();
    final levelController = Get.find<LevelController>();
    final durationController = Get.find<DurationController>();
    final cuisineController = Get.find<CuisineController>();
    final flavorController = Get.find<FlavorController>();
    return Obx(() {
      final level = levelController.levels;
      final selectedLevel = levelController.selectedLevel.value;
      final category = cateController.categories;
      final selected = cateController.selectedCategory.value;
      final duration = durationController.durations;
      final selectedDuration = durationController.selectedDuration.value;
      final cuisine = cuisineController.cusines;
      final selectedCuisine = cuisineController.selectedCusine.value;
      final flavor = flavorController.flavors;
      final selectedFlavor = flavorController.selectedFlavor.value;
      return Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(TText.lbFoodName),
            SizedBox(height: TSpace.spaceText),
            TInputTextFormField(
              controller: _foodController.txtFoodName,
              validate: (value) {
                return ValidatorBuilder.combine([
                  () => Validator.requireds(value),
                  () => Validator.foodName(value),
                ]);
              },
              hintText: TText.plEnterYourFoodName,
            ),

            SizedBox(height: TSpace.spaceItem),

            Text(TText.lbFoodDescription),
            SizedBox(height: TSpace.spaceText),
            TInputTextFormField(
              controller: _foodController.txtDescription,
              keyType: TextInputType.multiline,
              maxLines: 5,
              minLines: 3,
              maxLength: 500,
              textInputAction: TextInputAction.newline,
              hintText: TText.plFoodDescription,
            ),
            SizedBox(height: TSpace.spaceItem),
            Text(TText.lbFoodCategory),
            Wrap(
              spacing: 8,
              children: category.map((cat) {
                final isSelected = selected?.categoryId == cat.categoryId;
                return TChoiceChip(
                  label: Text(cat.categoryName),
                  isSelected: isSelected,
                  onSelect: (_) => cateController.selectCategory(cat),
                );
              }).toList(),
            ),
            SizedBox(height: TSpace.spaceText),

            SizedBox(height: TSpace.spaceItem),
            Text(TText.lbFoodlevel),
            Wrap(
              spacing: 8,
              children: level.map((le) {
                final isSelected = selectedLevel?.levelId == le.levelId;
                return TChoiceChip(
                  label: Text(le.levelName),
                  isSelected: isSelected,
                  onSelect: (_) => levelController.selectedLevel(le),
                );
              }).toList(),
            ),
            SizedBox(height: TSpace.spaceText),

            SizedBox(height: TSpace.spaceItem),
            Text(TText.lbFoodDuration),
            Wrap(
              spacing: 8,
              children: duration.map((d) {
                final isSelected = selectedDuration?.durationId == d.durationId;
                return TChoiceChip(
                  label: Text(d.description),
                  isSelected: isSelected,
                  onSelect: (_) {
                    durationController.selectDuration(d);
                    durationController.durationValue.value = d.durationInMin
                        .toDouble();
                  },
                );
              }).toList(),
            ),
            SizedBox(height: TSpace.spaceText),

            SizedBox(height: TSpace.spaceItem),
            Text(TText.lbFoodCuisine),
            Wrap(
              spacing: 8,
              children: cuisine.map((c) {
                final isSelected = selectedCuisine?.cuisineId == c.cuisineId;
                return TChoiceChip(
                  label: Text(c.cuisineName),
                  isSelected: isSelected,
                  onSelect: (_) => cuisineController.selectedCusine(c),
                );
              }).toList(),
            ),

            SizedBox(height: TSpace.spaceItem),
            Text(TText.lbFlavor),
            Wrap(
              spacing: 8,
              children: flavor.map((f) {
                final isSelected = selectedFlavor?.flavorId == f.flavorId;
                return TChoiceChip(
                  label: Text(f.flavorName),
                  isSelected: isSelected,
                  onSelect: (_) => flavorController.selectFlavor(f),
                );
              }).toList(),
            ),
            SizedBox(height: TSpace.spaceBetweenSection),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _foodController.isLoading.value
                    ? null
                    : () async {
                        if (_formKey.currentState!.validate()) {
                          await _foodController.saveFoodRecipe(
                            foodRecipeId: foodRecipeId,
                          );
                        }
                      },
                child: _foodController.isLoading.value
                    ? const TSpinkitFadingCircle()
                    : foodRecipeId == null
                    ? Text(TText.foodBtnSave)
                    : Text(TText.foodBtnEditSave),
              ),
            ),
          ],
        ),
      );
    });
  }
}
