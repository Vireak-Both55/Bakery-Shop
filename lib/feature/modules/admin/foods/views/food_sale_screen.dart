import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/cores/validators/validator.dart';
import 'package:bakery_shop/feature/cores/validators/validator_builder.dart';
import 'package:bakery_shop/feature/modules/admin/currencies/controllers/currency_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_sale_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_info_food_dish_icon.dart';
import 'package:bakery_shop/feature/modules/admin/sizes/controllers/size_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_choice_chip.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_input_form_field.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FoodSaleScreen extends StatelessWidget {
  FoodSaleScreen({super.key, this.foodId});
  final int? foodId;
  final _formKey = GlobalKey<FormState>();
  final _foodController = Get.find<FoodController>();
  final _foodSaleController = Get.find<FoodSaleController>();
  final _sizeController = Get.find<SizeController>();
  final _currencyController = Get.find<CurrencyController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          foodId != null ? "Mark Food Item as Sale" : "Food Items on Sale",
        ),
      ),
      body: Obx(() {
        final foodSale = _foodSaleController.food.value;
        final sizes = _sizeController.sizes;
        final selectedSize =
            _foodSaleController.sizeController.selectedSize.value as dynamic;
        final currencies = _foodSaleController.currencyController.currencies;
        final selectedCurrency =
            _currencyController.selectedCurrency.value as dynamic;

        if (_foodSaleController.isLoading.value) {
          return const Center(child: TSpinkitFadingCircle());
        }

        if (_foodSaleController.errorMessage.isNotEmpty) {
          return Center(child: Text(_foodSaleController.errorMessage.value));
        }
        final food = _foodController.food.value;
        if (food == null) {
          return const Center(child: Text("Food item not found"));
        }

        return Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TImageProviderHelper.imageBuilder(
                    food.foodImage,
                    food.foodImage,
                  ),
                ),

                const SizedBox(height: TSpace.spaceItem),
                Text(
                  food.foodName,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: TSpace.spaceItem),
                Text(
                  food.category!.categoryName,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: TSpace.spaceItem),
                Text(
                  food.description.toString(),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: TSpace.spaceItem),
                Text(
                  TText.foodInfomationofFoodDish,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: TSpace.spaceBetweenSection),
                TInfoFoodDishIcon(food: food),
                const SizedBox(height: TSpace.spaceBetweenSection),

                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TText.foodMarkAsSaleForm,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      SizedBox(height: TSpace.spaceBetweenSection),
                      Text(
                        TText.lbAmountToSale,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),

                      SizedBox(height: TSpace.spaceText),
                      TInputTextFormField(
                        controller: _foodSaleController.txtAmount,
                        hintText: TText.plEnterAmount,
                        keyType: TextInputType.number,
                        validate: (value) => ValidatorBuilder.combine([
                          () => Validator.amount(value),
                          () => Validator.requireds(value),
                        ]),
                      ),

                      SizedBox(height: TSpace.spaceItem),
                      Text(
                        TText.lbChooseSize,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      SizedBox(height: TSpace.spaceText),

                      Wrap(
                        spacing: 8,
                        children: sizes.map((s) {
                          final isSelected = selectedSize?.sizeId == s.sizeId;
                          return TChoiceChip(
                            label: Text(s.sizeName),
                            isSelected: isSelected,
                            onSelect: (_) => _foodSaleController.sizeController
                                .selectSize(s),
                          );
                        }).toList(),
                      ),

                      SizedBox(height: TSpace.spaceItem),
                      Text(
                        TText.lbChooseCurrency,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      SizedBox(height: TSpace.spaceText),
                      Wrap(
                        spacing: 8,
                        children: currencies.map((c) {
                          final isSelected =
                              selectedCurrency?.currencyId == c.currencyId;
                          return TChoiceChip(
                            label: Text(c.currencyName),
                            isSelected: isSelected,
                            onSelect: (_) => _foodSaleController
                                .currencyController
                                .selectCurrency(c),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: TSpace.spaceItem),
                      Text("Do you want to put this food on sale?"),
                      SizedBox(height: TSpace.spaceText),

                      Obx(
                        () => Switch(
                          value: _foodSaleController.onSaleFood.value,
                          onChanged: (value) {
                            _foodSaleController.onSaleFood.value = value;
                          },
                        ),
                      ),
                      SizedBox(height: TSpace.spaceBetweenSection),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _foodSaleController.saveFood(
                                food: foodSale,
                                foodRecipeId: foodId!,
                              );
                            }
                          },
                          child: Text("Save"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
