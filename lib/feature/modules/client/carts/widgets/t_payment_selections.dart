import 'dart:developer';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/data/models/payments/payment.dart';
import 'package:bakery_shop/feature/modules/admin/payments/controllers/payment_controller.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_awesome_dialog.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_spinkit_fading_circle.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart'; // 🚀 Added standard direct QR library

class TPaymentSelections extends StatelessWidget {
  const TPaymentSelections({
    super.key,
    required this.paymentTypes,
    required this.seletedPaymentType,
    required this.paymentController,
    required this.cart,
    required this.profileController,
  });

  final List<Payment> paymentTypes;
  final dynamic seletedPaymentType;
  final PaymentController paymentController;
  final CartController cart;
  final ProfileController profileController;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.5,
      ),
      itemCount: paymentTypes.length,
      itemBuilder: (context, index) {
        final p = paymentTypes[index];
        final isSelected = seletedPaymentType?.paymentTypeId == p.paymentTypeId;

        return GestureDetector(
          onTap: () async {
            paymentController.selectPaymentType(p);

            if (p.paymentTypeId == 5) {
              final double amount = cart.grantTotal.value;
              final String billId =
                  "INV${DateTime.now().millisecondsSinceEpoch.toString()}";

              Get.dialog(
                const Center(child: TSpinkitFadingCircle()),
                barrierDismissible: false,
              );

              final bool qrReady = await paymentController.prepareQrCode(
                amount: amount,
                billId: billId,
              );

              if (Get.isDialogOpen ?? false) {
                Navigator.of(context, rootNavigator: true).pop();
              }

              if (cart.cartList.isEmpty) {
                Get.snackbar(
                  "Message",
                  "Your cart is empty. Please add items to your cart before proceeding to payment.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              if (profileController.profile.value == null) {
                Get.snackbar(
                  "Message",
                  "User profile not found. Please ensure you are logged in and have a valid profile.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              if (profileController.profile.value?.username == null) {
                Get.snackbar(
                  "Message",
                  "Username not found in profile. Please ensure your profile has a valid username.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              // if (profileController.profile.value?.profileImage == null) {
              //   Get.snackbar(
              //     "Message",
              //     "Profile image not found. Please ensure your profile has a valid profile image.",
              //     snackPosition: SnackPosition.BOTTOM,
              //     backgroundColor: Colors.red,
              //     colorText: Colors.white,
              //   );
              //   return;
              // }
              if (profileController.profile.value?.phoneNumber == null ||
                  profileController.profile.value!.phoneNumber.isEmpty) {
                Get.snackbar(
                  "Message",
                  "Phone Number not found. Please ensure your profile has a valid profile phone Number.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }
              if (profileController.profile.value?.location == null ||
                  profileController.profile.value!.location!.isEmpty) {
                Get.snackbar(
                  "Message",
                  "Location not found. Please ensure your profile has a valid profile Location.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              if (profileController.profile.value?.email == null ||
                  profileController.profile.value!.email!.isEmpty) {
                Get.snackbar(
                  "Message",
                  "Email not found in profile. Please ensure your profile has a valid email address.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }
              if (!qrReady) {
                Get.snackbar(
                  "Message",
                  paymentController.paymentError.value.isNotEmpty
                      ? paymentController.paymentError.value
                      : "Failed to generate QR code. Please try again.",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              late final AwesomeDialog khqrDialog;

              khqrDialog = TAwesomeDialog.openKHQRDialog(
                title: "Scan To Pay",
                description: "",
                childern: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Scan To Pay",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: TSpace.spaceBetween),
                    Text(
                      "\$$amount",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: TSpace.spaceBetween),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: QrImageView(
                        eyeStyle: QrEyeStyle(color: TBrandColor.primary700),
                        data: paymentController.qrCodeMerchant.value,
                        version: QrVersions.auto,
                        embeddedImageStyle: QrEmbeddedImageStyle(
                          size: Size(64, 48),
                          color: Colors.transparent,
                        ),
                        embeddedImage: AssetImage(
                          "assets/logo_app/bakery_shop_logo.png",
                        ),
                        dataModuleStyle: QrDataModuleStyle(
                          color: TBrandColor.primary700,
                        ),
                        size: 300,
                      ),
                    ),

                    SizedBox(height: TSpace.spaceBetween),
                    Obx(
                      () => paymentController.isPolling.value
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(
                                  height: 50,
                                  child: TSpinkitFadingCircle(),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Waiting for payment...",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
                onOk: () => paymentController.stopPolling(),
                onDismissCallback: (dismissType) {
                  paymentController.stopPolling();
                },
              );
              final int singleCartUserId = cart.cartList.isNotEmpty
                  ? (cart.cartList.first.cartUserId ?? 0)
                  : 0;
              paymentController.startPollingInBackground(
                cartIds: singleCartUserId,
                amount: amount,
                billId: billId,
                onSuccess: () {
                  khqrDialog.dismiss();
                  Get.snackbar(
                    "Payment Successful",
                    "Your order has been placed successfully!",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 4),
                  );
                },
                onTimeout: () {
                  khqrDialog.dismiss();
                  Get.snackbar(
                    "Payment Timeout",
                    "We didn't receive your payment in time. Bill: $billId",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 5),
                  );
                },
              );
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? TBrandColor.primary600
                  : TBrandColor.primary200,
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 4),
              ],
            ),
            child: Text(
              p.paymentTypeName,
              style: TextStyle(
                color: isSelected ? Colors.white : TBrandColor.primary700,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      },
    );
  }
}
