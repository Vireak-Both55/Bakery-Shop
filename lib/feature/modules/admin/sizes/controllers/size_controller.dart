import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/sizes/size_service.dart';
import 'package:bakery_shop/feature/data/models/size/size.dart';
import 'package:get/get.dart';

class SizeController extends GetxController {
  final _sizeService = Get.find<SizeService>();
  final sizes = <Size>[].obs;
  final selectedSize = Rxn();
  StreamSubscription? _subSize;
  @override
  void onInit() {
    super.onInit();
    _listenSize();
  }

  void selectSize(Size size) {
    selectedSize.value = size;
  }

  @override
  void onClose() {
    _subSize?.cancel();
    super.onClose();
  }

  void _listenSize() {
    _subSize?.cancel();
    try {
      _subSize = _sizeService.fetchAllSize().listen((data) {
        sizes.assignAll(data);
        log("Controller size listen : ${data.map((e) => e.toJson()).toList()}");
        data.map((e) => e.toJson()).toList();
      });
    } catch (e) {
      log("Controller size listen error : ${e.toString()}");
    }
  }
}
