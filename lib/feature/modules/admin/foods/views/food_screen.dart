import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_food_form.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_open_container_mark_sale_food.dart';
import 'package:bakery_shop/feature/modules/admin/foods/widgets/t_photo_upload_widget_food.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key, this.onClose, this.foodRecipeId});
  final VoidCallback? onClose;
  final int? foodRecipeId;
  @override
  Widget build(BuildContext context) {
    final foodController = Get.find<FoodController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(foodRecipeId == null ? TText.foodDish : "Edit Food Dish"),
        leading: IconButton(
          onPressed: () {
            onClose?.call();
            foodController.clear();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Obx(() {
        if (foodController.isLoading.value) {
          return Center(child: TSpinkitFadingCircle());
        }
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(TSpace.spacePadding),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TPhotoUploadWidgetFood(),
                  SizedBox(height: TSpace.spaceBetweenSection),
                  TFoodForm(foodRecipeId: foodRecipeId),

                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
