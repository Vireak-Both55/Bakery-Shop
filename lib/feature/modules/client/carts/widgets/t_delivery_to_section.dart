import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/theme/t_outline_button_theme.dart';
import 'package:bakery_shop/feature/data/models/payments/payment.dart';
import 'package:bakery_shop/feature/modules/admin/payments/controllers/payment_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_input_form_field.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_under_line_input_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TDeliveryToSection extends StatelessWidget {
  TDeliveryToSection({super.key});
  // final cartController = Get.find<CartController>();
  final paymentController = Get.find<PaymentController>();
  final profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final profile = profileController.profile.value;
      if (profileController.isLoading.value) {
        return Center(child: TSpinkitFadingCircle());
      }
      if (profile == null) {
        return Center(child: Text("Profile Not Found."));
      }
      return Card(
        elevation: 20,
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.person, color: TBrandColor.primary600),
                  SizedBox(width: TSpace.spaceItem),
                  Text(
                    profile.username,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
              ),
              SizedBox(height: TSpace.spaceBetween),
              Row(
                children: [
                  Icon(Icons.location_on, color: TBrandColor.primary600),
                  SizedBox(width: TSpace.spaceItem),
                  Text(
                    profile.location.toString(),
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      profileController.editLocation();
                    },
                    icon: Icon(Icons.edit, color: TBrandColor.primary600),
                  ),
                ],
              ),
              SizedBox(height: TSpace.spaceBetween),
              Row(
                children: [
                  Icon(Icons.phone, color: TBrandColor.primary600),
                  SizedBox(width: TSpace.spaceItem),
                  Column(
                    children: [
                      Text(
                        profile.phoneNumber,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      profileController.editPhoneNumber();
                    },
                    icon: Icon(Icons.edit, color: TBrandColor.primary600),
                  ),
                ],
              ),
              SizedBox(height: TSpace.spaceBetweenSection),
              Row(
                children: [
                  Text(
                    "Remark: ",
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(width: TSpace.spaceText),
                  Expanded(
                    child: TUnderLineInputBorder(
                      controller: paymentController.txtRemark,
                      hintText: "Note (Optional)",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
