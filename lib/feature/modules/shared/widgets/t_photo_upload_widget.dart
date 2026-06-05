import 'dart:io';
import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_picker_ui_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_picker_ui/flutter_image_picker_ui.dart';

class TPhotoUploadWidget extends StatelessWidget {
  const TPhotoUploadWidget({
    super.key,
    required this.subtitleSizeAndType,
    required this.title,
    required this.onImagePicked,
  });
  final String subtitleSizeAndType;
  final String title;
  final ValueChanged<File?> onImagePicked;
  @override
  Widget build(BuildContext context) {
    return PhotoUploadWidget.custom(
      onImagePicked: onImagePicked,
      onCreate: (controller) {
      },
      icon: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          color: TBrandColor.primary100,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: const Icon(
          Icons.add_a_photo_outlined,
          size: 32,
          color: TBrandColor.primary300,
        ),
      ),
      title: title,
      titleStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      subtitle: subtitleSizeAndType,
      subtitleStyle: const TextStyle(),
      padding: const EdgeInsets.all(24),
      cameraBtnDecoration: ElevatedButton.styleFrom(),
      galleryBtnDecoration: OutlinedButton.styleFrom(),
      cameraIcon: const Icon(Icons.photo_camera, size: 20),
      galleryIcon: const Icon(Icons.photo_library, size: 20),
    );
  }
}
