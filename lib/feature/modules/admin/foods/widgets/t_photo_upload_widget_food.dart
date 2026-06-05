import 'dart:io';
import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_picker_ui_helper.dart';
import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/admin/foods/controllers/food_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_photo_upload_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TPhotoUploadWidgetFood extends StatelessWidget {
  TPhotoUploadWidgetFood({super.key});
  final _foodController = Get.find<FoodController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() {
          final File? localFile = _foodController.imageSelectedImage.value;
          final String networkUrl = _foodController.foodImage.value;
          if (localFile == null && networkUrl.isEmpty) return const SizedBox.shrink();
          return Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Center(
                    child: TImageProviderHelper.imageBuilder(
                      localFile?.path ?? "", 
                      networkUrl,
                    ),
                  ),
                ),
                Positioned(
                  top: 5,
                  right: 5,
                  child: IconButton(
                    onPressed: () => _foodController.clearImage(),
                    icon: const CircleAvatar(
                      backgroundColor: Colors.red,
                      radius: 15,
                      child: Icon(Icons.close, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),

        // 2. THE PICKER TRIGGER
        TPhotoUploadWidget(
          title: TText.foodUploadPhoto,
          subtitleSizeAndType: TText.foodSizeAndPNGAndJPGPhoto,
          onImagePicked: (File? value) {
            if (value != null) {
              _foodController.setFoodRecipeImage(value);
            }
          },
        ),
      ],
    );
  }
}