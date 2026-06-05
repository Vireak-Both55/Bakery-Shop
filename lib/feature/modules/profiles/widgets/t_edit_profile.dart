import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/cores/validators/validator.dart';
import 'package:bakery_shop/feature/cores/validators/validator_builder.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/widgets/t_profile_avatar.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_under_line_input_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TEditProfile extends StatefulWidget {
  const TEditProfile({super.key});

  @override
  State<TEditProfile> createState() => _TEditProfileState();
}

class _TEditProfileState extends State<TEditProfile> {
  final profileController = Get.find<ProfileController>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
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
          Center(child: TProfileAvatar()),
          SizedBox(height: TSpace.spaceItem),
          Text(
            TText.profileInfo,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TText.profileUsernamr,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                SizedBox(height: TSpace.spaceItem),
                TUnderLineInputBorder(
                  controller: profileController.txtUserName,
                  prefixIcon: Icon(Icons.person),
                  validator: (value) {
                    return ValidatorBuilder.combine([
                      () => Validator.requireds(value),
                      () => Validator.userName(value),
                    ]);
                  },
                ),

                SizedBox(height: TSpace.spaceBetween),
                Text(
                  TText.profileEmail,
                  style: Theme.of(context).textTheme.labelMedium,
                ),

                TUnderLineInputBorder(
                  typekey: TextInputType.emailAddress,
                  controller: profileController.txtEmail,
                  validator: (value) {
                    return ValidatorBuilder.combine([
                      () => Validator.requireds(value),
                      () => Validator.email(value),
                    ]);
                  },
                  prefixIcon: Icon(Icons.email),
                ),
                SizedBox(height: TSpace.spaceBetween),
                Text(
                  TText.profilePhoneNumber,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                TUnderLineInputBorder(
                  typekey: TextInputType.phone,
                  controller: profileController.txtPhoneNumber,
                  prefixIcon: Icon(Icons.phone),
                ),
                SizedBox(height: TSpace.spaceBetween),
                Text(
                  TText.profileLocation,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                TUnderLineInputBorder(
                  controller: profileController.txtLocation,
                  prefixIcon: Icon(Icons.location_on_rounded),
                ),

                SizedBox(height: TSpace.spaceBetweenSection),

                SizedBox(
                  width: double.infinity,
                  child: Obx((){
                    return ElevatedButton(onPressed: profileController.isLoading.value ? null : () async {
                                if (_formKey.currentState!.validate()) {
                                  await profileController.changeProfile();
                                }
                              }, child:  profileController.isLoading.value
                            ? const CircularProgressIndicator()
                            : Text(TText.profileSave),);
                  })
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}
