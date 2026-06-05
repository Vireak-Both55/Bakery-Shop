import 'package:bakery_shop/feature/modules/admin/payments/controllers/payment_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/widgets/t_payment_selections.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TPaymentSection extends StatelessWidget {
  TPaymentSection({super.key});
  final paymentController = Get.find<PaymentController>();
  final cartController = Get.find<CartController>();
  final profileController = Get.find<ProfileController >();
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final paymentTypes = paymentController.patmentTypes.value;
      final seletedPaymentType = paymentController.selectedPaymentType.value;
      return TPaymentSelections(
        paymentTypes: paymentTypes,
        seletedPaymentType: seletedPaymentType,
        paymentController: paymentController,
        cart: cartController, profileController:profileController  ,
      );
    });
  }
}
