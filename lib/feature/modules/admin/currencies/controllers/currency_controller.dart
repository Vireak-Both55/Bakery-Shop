import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/currency/currency_service.dart';
import 'package:bakery_shop/feature/data/models/currency/currency.dart';
import 'package:get/get.dart';

class CurrencyController extends GetxController {
  final _currencyService = Get.find<CurrencyService>();
  final currencies = <Currency>[].obs;
  final selectedCurrency = Rxn();
  StreamSubscription? _subCurrency;
  @override
  void onInit() {
    super.onInit();
    _listenCurrency();
  }

  void selectCurrency(Currency currency) {
    selectedCurrency.value = currency;
  }

  void _listenCurrency() {
    _subCurrency?.cancel();
    try {
      _subCurrency = _currencyService.fetchAllCurrencies().listen((data) {
        currencies.value = data;
        data.map((e) => e.toJson()).toList();

        log(
          "Controller currency listen  : ${data.map((e) => e.toJson()).toList()}",
        );
      });
    } catch (e) {
      log("Controller currency listen error : ${e.toString()}");
    }
  }
}
