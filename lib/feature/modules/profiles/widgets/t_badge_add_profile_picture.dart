import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_picker_ui_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TBadgeAddProfilePicture extends StatelessWidget {
  const TBadgeAddProfilePicture({super.key});

  @override
  Widget build(BuildContext context) {
    final controllerProfile = Get.find<ProfileController>();
    return Positioned(
      bottom: 5,
      right: 0,
      child: GestureDetector(
        onTap: () => controllerProfile.pickProfileImage(),
        child: Container(
          width: 25,
          height: 25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: TBrandColor.primary400,
          ),
          child: Icon(Icons.edit, size: 16, color: Colors.white),
        ),
      ),
    );
  }
}
