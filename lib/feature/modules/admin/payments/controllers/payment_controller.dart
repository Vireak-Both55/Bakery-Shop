import 'dart:async';
import 'dart:developer';
import 'package:bakery_shop/feature/cores/constants/api_contant.dart';
import 'package:bakery_shop/feature/cores/networks/api_dio.dart';
import 'package:bakery_shop/feature/cores/services/payments/payment_service.dart';
import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:bakery_shop/feature/data/models/payments/payment.dart';
import 'package:bakery_shop/feature/modules/admin/orders/controllers/order_food_controller.dart';
import 'package:bakery_shop/feature/modules/admin/orders/views/order_recipe_screen.dart';
import 'package:bakery_shop/feature/modules/client/carts/controllers/cart_controller.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;
import 'package:khqrcode/khqrcode.dart';

class PaymentController extends GetxController {
  final _paymentService = Get.find<PaymentService>();
  final _cartController = Get.find<CartController>();
  final _orderFoodOrder = Get.find<OrderFoodController>();
  final patmentTypes = <Payment>[].obs;
  final selectedPaymentType = Rxn<Payment>();
  final qrCodeMerchant = ''.obs;
  final isGeneratingQr = false.obs;
  final qrMd5Hash = ''.obs;
  final isPolling = false.obs;
  final paymentSuccess = false.obs;
  final paymentError = ''.obs;

  final txtRemark = TextEditingController();
  StreamSubscription? _subPaymentType;

  @override
  void onInit() {
    super.onInit();
    _listenPaymentType();
  }

  @override
  void onClose() {
    _subPaymentType?.cancel();
    isPolling.value = false;
    txtRemark.dispose();
    super.onClose();
  }

  void selectPaymentType(Payment payment) {
    selectedPaymentType.value = payment;
  }

  Future<bool> prepareQrCode({
    required double amount,
    required String billId,
  }) async {
    isGeneratingQr.value = true;
    paymentError.value = '';
    paymentSuccess.value = false;
    qrCodeMerchant.value = '';
    try {
      final expireTime = DateTime.now()
          .add(const Duration(minutes: 15))
          .millisecondsSinceEpoch;
      final double formatted = double.parse(amount.toStringAsFixed(2));
      log("Bakong Account: ${ApiContant.bakongAccId}");
      log("Amount to generate: $formatted");
      final response = IndividualInfo(
        bakongAccountId: ApiContant.bakongAccId,
        acquiringBank: "Bakong",
        currency: KHQRDataConst.currency['usd']!,
        amount: formatted,
        merchantName: "Bakery Shop",
        merchantCity: "Phnom Penh",
        billNumber: billId,
        expirationTimestamp: expireTime,
      );

      final bakongKHQR = BakongKHQR();
      final result = bakongKHQR.generateIndividual(response);
      if (!result.isSuccess) {
        paymentError.value = result.status.message.toString();
        log("KHQR GENERATE FAILED: ${result.status.message}");
        return false;
      }
      qrCodeMerchant.value = result.data!.qr;
      qrMd5Hash.value = result.data!.md5Hash;
      log("KHQR GENERATED SUCCESS | MD5 HASH: ${result.data!.md5Hash}");
      final verify = BakongKHQR.verify(result.data!.qr);
      if (!verify.isValid) {
        paymentError.value = "Generated QR is invalid";
        return false;
      }
      return true;
    } catch (e, st) {
      log("KHQR Generate Fail: $e\n$st");
      paymentError.value = "Failed to generate QR code.";
      return false;
    } finally {
      isGeneratingQr.value = false;
    }
  }

  void startPollingInBackground({
    required double amount,
    required String billId,
    required int cartIds,
    required VoidCallback onSuccess,
    required VoidCallback onTimeout,
  }) {
    log("START POLLING | md5: ${qrMd5Hash.value}");
    _waitForPaymentConfirmation(
      cartIds: cartIds,
      qrMd5Hash.value,
      amount,
      billId,
      onSuccess: onSuccess,
      onTimeout: onTimeout,
    );
  }

  void stopPolling() {
    isPolling.value = false;
    log("Polling stopped by user.");
  }

  void _listenPaymentType() {
    _subPaymentType?.cancel();
    try {
      _subPaymentType = _paymentService.fetchAllPaymentType().listen(
        (data) => patmentTypes.assignAll(data),
        onError: (e) => log("PaymentType stream error: $e"),
      );
    } catch (e) {
      log("PaymentType listen error: $e");
    }
  }

  Future<void> _waitForPaymentConfirmation(
    String md5Hash,
    double amount,
    String billId, {
    required int cartIds,
    required VoidCallback onSuccess,
    required VoidCallback onTimeout,
  }) async {
    isPolling.value = true;
    int retryCount = 0;
    const int maxRetries = 45;
    log(
      "Starting payment confirmation polling for bill: $billId, md5: $md5Hash",
    );
    while (retryCount < maxRetries && isPolling.value) {
      try {
        final response = await ApiDio().apiDio.post(
          ApiContant.bakongUrl,
          data: {"md5": md5Hash},
        );
        log("Direct Network Gateway Code Returned: ${response.statusCode}");
        bool isPaid = false;
        if (response.statusCode == 200) {
          final resData = response.data;
          if (resData?['paid'] != null) {
            isPaid = resData['paid'] == true;
          } else if (resData?['responseCode']?.toString() == "0" ||
              resData?['responseMessage']?.toString().toUpperCase() ==
                  "SUCCESS") {
            isPaid = true;
          } else {
            isPaid =
                resData?['data']?['status']?.toString().toUpperCase() ==
                "SUCCESS";
          }
        }
        if (isPaid) {
          if (paymentSuccess.value) {
            log("Payment already marked as success, skipping duplicate");
            return;
          }
          paymentSuccess.value = true;
          isPolling.value = false;
          log("PAYMENT CONFIRMED - Saving order to database...");
          try {
            final order = OrderFoods(
              cartUserId: cartIds,
              paymentTypeId: selectedPaymentType.value?.paymentTypeId ?? 1,
              remark: txtRemark.text,
              totalPrice: amount,
              billNumber: billId,
            );
            final orderFood = await _orderFoodOrder.saveOrderFood(order);
            final activeCartList = _cartController.cartList.value;
            final orderId = orderFood?.orderId;
            for (final item in activeCartList) {
              final order = OrderItems(
                orderId: orderId!,
                foodId: item.foods!.foodId!,
                quantity: item.quantity,
                unitPrice: item.foods!.amount,
              );
              log(
                "Saving child OrderItem entry -> Food ID: ${item.foods!.foodId!}",
              );
              await _orderFoodOrder.saveOrderItem(order);
            }
            log("Saving order food with cartId: $cartIds");
            log("ORDER SAVED SUCCESSFULLY");
            await _cartController.removeAllCart();
            await Get.to(() => OrderRecipeScreen(orderId: orderId));
          } catch (e, st) {
            log("ERROR SAVING ORDER: $e\n$st");
            paymentError.value =
                "Order database save failed but payment was received.";
            onSuccess();
            return;
          }
          log("Calling onSuccess callback now");
          onSuccess();
          return;
        }
        log(
          "Waiting payment... attempt: ${retryCount + 1}/$maxRetries (isPaid: $isPaid)",
        );
      } catch (e, st) {
        log("POLL ERROR HANDLER CATCH: $e\n$st");
      }
      await Future.delayed(const Duration(seconds: 4));
      retryCount++;
    }

    if (!paymentSuccess.value && isPolling.value) {
      isPolling.value = false;
      paymentError.value = "Payment not confirmed in time. Bill: $billId";
      log("PAYMENT TIMEOUT - Bill: $billId (max retries exceeded)");
      onTimeout();
    }
  }
}
