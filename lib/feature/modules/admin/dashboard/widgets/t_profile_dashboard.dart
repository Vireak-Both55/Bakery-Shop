import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TProfileDashboard extends StatelessWidget {
  TProfileDashboard({super.key});
  final authController = Get.put<AuthController>(AuthController());
  final profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final profile = profileController.profile.value;
      final imagePath = profileController.profileImage.value;
      final username = profileController.profile.value?.username ?? "U";
      final networkUrl = profileController.profile.value?.profileImage ?? "";
      if (profile == null) {
        return const Center(child: TSpinkitFadingCircle());
      }
      return Row(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: TBrandColor.primary600,
                child: ClipOval(
                  child: TImageProviderHelper.buildImage(
                    imagePath,
                    networkUrl,
                    username,
                  ),
                ),
              ),
              SizedBox(width: TSpace.spaceItem),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.username,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(width: TSpace.spaceItem),
                  Row(
                    children: [
                      Icon(
                        Icons.email,
                        color: TBrandColor.primary600,
                        size: 22,
                      ),
                      SizedBox(width: TSpace.spaceText),
                      Text(
                        "${profile.email}",
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                  SizedBox(width: TSpace.spaceItem),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: TBrandColor.primary600,
                        size: 22,
                      ),
                      SizedBox(width: TSpace.spaceText),
                      Text("${profile.location}"),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );
    });
  }
}
