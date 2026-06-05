import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_provider_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TProfile extends StatefulWidget {
  const TProfile({super.key});

  @override
  State<TProfile> createState() => _TProfileState();
}

class _TProfileState extends State<TProfile> {
  final profileController = Get.find<ProfileController>();
  final authController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final imagePath = profileController.profileImage.value;
      final username = profileController.profile.value?.username ?? "U";
      final networkUrl = profileController.profile.value?.profileImage ?? "";
      if (profileController.isLoading.value) {
        return Center(child: TSpinkitFadingCircle());
      }

      final profile = profileController.profile.value;
      if (profile == null) {
        return Center(child: Text(TText.profileNotFount));
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              radius: 64,
              backgroundColor: TBrandColor.primary600,
              child: ClipOval(
                child: TImageProviderHelper.buildImage(
                  imagePath,
                  networkUrl,
                  username,
                ),
              ),
            ),
          ),

          SizedBox(height: TSpace.spaceBetween),

          Center(
            child: Text(
              profile.username,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),

          SizedBox(height: TSpace.spaceBetweenSection),
          Text(TText.appSetting),

          SizedBox(height: TSpace.spaceItem),

          ListView(
            shrinkWrap: true,
            children: [
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text(TText.profileEdit),
                      trailing: Icon(Icons.arrow_forward_ios_rounded),
                      onTap: () {
                        Get.toNamed(AppPage.editProfile);
                      },
                    ),
                    // ListTile(
                    //   leading: Icon(Icons.lock),
                    //   title: Text(TText.changePassword),
                    //   trailing: Icon(Icons.arrow_forward_ios_rounded),
                    //   onTap: () {},
                    // ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                authController.signOut();
              },
              child: Text(TText.profileLogot),
            ),
          ),
        ],
      );
    });
  }
}
