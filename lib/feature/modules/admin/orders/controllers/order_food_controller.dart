import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:bakery_shop/feature/cores/services/order_items/order_item_service.dart';
import 'package:bakery_shop/feature/cores/services/orders/order_food_service.dart';
import 'package:bakery_shop/feature/data/models/order_items/order_items.dart';
import 'package:bakery_shop/feature/data/models/orders/order_foods.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class OrderFoodController extends GetxController {
  final _orderFoodService = Get.find<OrderFoodService>();
  final _orderItemService = Get.find<OrderItemService>();
  final orderFoodList = <OrderFoods>[].obs;
  final orderFoodDetailById = Rxn<OrderFoods>();
  final orderFooodTodayList = <OrderFoods>[].obs;
  final orderItemById = <OrderItems>[].obs;
  final orderItemList = <OrderItems>[].obs;
  final saleToday = 0.0.obs;
  final isLoading = false.obs;

  StreamSubscription? _subOrderFood;
  StreamSubscription? _subOrderSaleToday;
  StreamSubscription? _subOrderItem;
  StreamSubscription? _subOrderFoodToday;
  StreamSubscription? _subOrderFoodById;
  StreamSubscription? _subOrderFoodDetailById;

  @override
  void onInit() {
    super.onInit();
    _listenOrderFood();
    _listensumAmountOrderFoodToday();
    _listenOrderItem();
    _listenOrderFoodToday();
  }

  @override
  void onClose() {
    _subOrderFood?.cancel();
    _subOrderSaleToday?.cancel();
    _subOrderItem?.cancel();
    _subOrderFoodToday?.cancel();
    _subOrderFoodById?.cancel();
    super.onClose();
  }

  void _listenOrderFood() {
    try {
      _subOrderFood = _orderFoodService.fetchAllOrderFood().listen((data) {
        orderFoodList.assignAll(data);
        log("Controller listen order food : $orderFoodList");
      });
    } catch (e) {
      log("Controller listen order food fail : ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  void orderFoodById(int? order) {
    if (order == null) {
      log("Controller order item by id error: order parameter is null.");
      return;
    }
    try {
      _subOrderFoodById = _orderItemService.fetchOrderItemById(order).listen((
        data,
      ) {
        orderItemById.assignAll(data);
        log("Controller order item by Id : $orderItemById");
      });
    } catch (e) {
      log("Controller order item by id erro : $e");
    }
  }

  void orderFoodDetailByIds(int? orderId){
    isLoading.value = true;
    _subOrderFoodDetailById?.cancel();
    try {
      _subOrderFoodDetailById = _orderFoodService.fetchOrderFoodById(orderId).listen((data){
        orderFoodDetailById.value = data;
      });
      log("Controller order food by Id : ${orderFoodDetailById.value}");
    } catch (e) {
      log("Controller order food by id erro : $e");
    }finally{
      isLoading.value = false;
    }
  }

  void _listenOrderFoodToday() {
    try {
      _subOrderFood = _orderFoodService.fetchAllOrderFoodToday().listen((data) {
        orderFooodTodayList.assignAll(data);
        log("Controller listen order food : $orderFooodTodayList");
      });
    } catch (e) {
      log("Controller listen order food fail : ${e.toString()}");
    }finally{
      isLoading.value = false;
    }
  }

  Future<OrderFoods?> saveOrderFood(OrderFoods order) async {
    try {
      final savedOrder = await _orderFoodService.insertOrderFood(order);
      log("Controller Order food save successful");
      return savedOrder;
    } catch (e) {
      log("Controller order food fail to save: $e");
      return null;
    }
  }

  Future<void> saveOrderItem(OrderItems order) async {
    try {
      final saveOrder = await _orderItemService.insertOrderItem(order);
      log("Controller Order item save successful");
    } catch (e) {
      log("Controller order item fail to save");
    }
  }

  void _listenOrderItem() {
    try {
      _subOrderItem = _orderItemService.fetchAllOrderItem().listen((data) {
        orderItemList.assignAll(data);
        log("Controller order food sum  : $orderItemList");
      });
    } catch (e) {
      log("Controller order item fail : $e");
    }
  }

  void _listensumAmountOrderFoodToday() {
    try {
      _subOrderSaleToday = _orderFoodService.sumAmountOrderFood().listen((
        data,
      ) {
        saleToday.value = data ?? 0.0;
        log("Controller order food sum  : $saleToday");
      });
    } catch (e) {
      log("Controller order food sum fail : $e");
    }
  }

  Future<void> downloadAndOpenRecipePDF({
    required List<OrderItems> orderItems,
    required int? orderId,
    required String? payerName,
  }) async {
    final pdf = pw.Document();
    final pw.TextStyle boldStyle = pw.TextStyle(
      font: pw.Font.helveticaBold(),
      fontSize: 12,
      fontWeight: pw.FontWeight.bold,
    );
    final pw.TextStyle regularStyle = pw.TextStyle(
      font: pw.Font.helvetica(),
      fontSize: 12,
    );
    final pw.TextStyle italicStyle = pw.TextStyle(
      font: pw.Font.helveticaOblique(),
      fontSize: 12,
      fontStyle: pw.FontStyle.italic,
    );

    try {
      pdf.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(32),
          build: (pw.Context context) {
            return [
              pw.Header(
                level: 0,
                child: pw.Text(
                  "BAKERY SHOP RECIPE ORDER #${orderId?.toString() ?? 'N/A'}",
                  style: pw.TextStyle(
                    font: pw.Font.helveticaBold(),
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 12),
              pw.Text(
                "Customer Name: ${payerName.toString()}",
                style: regularStyle,
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                "Baking Formulations / Items Ordered:",
                style: pw.TextStyle(
                  font: pw.Font.helveticaBold(),
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Divider(thickness: 1),
              pw.SizedBox(height: 10),
              ...orderItems.map((item) {
                final String qtyText = (item.quantity).toString();
                final String itemNameText = item.foods!.foodRecipes!.foodName
                    .toString();
                return pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 6),
                  child: pw.Row(
                    children: [
                      pw.Text("$qtyText x ", style: boldStyle),
                      pw.Expanded(
                        child: pw.Text(itemNameText, style: regularStyle),
                      ),
                      pw.Text(
                        "\$${item.unitPrice.toStringAsFixed(2)}",
                        style: boldStyle,
                      ),
                    ],
                  ),
                );
              }),
              pw.Divider(thickness: 1),
              pw.SizedBox(height: 10),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Text(
                    "Total Amount: ",
                    style: pw.TextStyle(
                      font: pw.Font.helveticaBold(),
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    "\$${orderItems.fold(0.0, (sum, item) => sum + (item.unitPrice)).toStringAsFixed(2)}",
                    style: pw.TextStyle(
                      font: pw.Font.helveticaBold(),
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.green700,
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 30),
              pw.Divider(thickness: 0.5),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text(
                  "Thank you for baking with us!",
                  style: italicStyle,
                ),
              ),
            ];
          },
        ),
      );
    } catch (layoutError) {
      log(
        "CRITICAL ERROR DURING PDF CONTENT GENERATION: ${layoutError.toString()}",
      );
      return;
    }
    try {
      final Directory temporaryFolder = await getTemporaryDirectory();
      if (!await temporaryFolder.exists()) {
        await temporaryFolder.create(recursive: true);
      }
      final int timestamp = DateTime.now().millisecondsSinceEpoch;
      final String fileLocation =
          "${temporaryFolder.path}/Recipe_Order_${orderId ?? 'temp'}_$timestamp.pdf";

      final File targetFile = File(fileLocation);
      final Uint8List bytes = await pdf.save();
      await targetFile.writeAsBytes(bytes, flush: true);
      final result = await OpenFilex.open(fileLocation);

      if (result.type != ResultType.done) {
        Get.showSnackbar(
          GetSnackBar(
            title: "Receipt Saved Successfully!",
            message:
                "Saved to storage. Install a viewer app to preview directly.",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.blueAccent,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      log("PDF Device IO stream error: ${e.toString()}");
      Get.showSnackbar(
        GetSnackBar(
          title: "Download Failed",
          message: "Could not safely write file stream to local cache path.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }
}
