import 'dart:io';

import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/widgets/t_badge_add_profile_picture.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TProfileAvatar extends StatelessWidget {
  const TProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    return Obx(() {
      final imagePath = controller.profileImage.value;
      final username = controller.profile.value?.username ?? "U";
      final networkUrl = controller.profile.value?.profileImage ?? "";
      return Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: 64,
            backgroundColor: TBrandColor.primary300,
            child: ClipOval(
              child: TImageProviderHelper.buildImage(
                imagePath,
                networkUrl,
                username,
              ),
            ),
          ),
          TBadgeAddProfilePicture(),
        ],
      );
    });
  }
}
