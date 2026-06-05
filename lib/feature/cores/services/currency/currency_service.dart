import 'dart:developer';

import 'package:bakery_shop/feature/data/models/currency/currency.dart';
import 'package:bakery_shop/feature/data/repositories/currency/currency_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CurrencyService implements CurrencyRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblCurrency = "currency_type";

  @override
  Stream<List<Currency>> fetchAllCurrencies() {
    return _client.from(_tblCurrency).stream(primaryKey: ["currency_id"]).asyncMap((
      data,
    ) async {
      final currencyPayload = data
          .map((row) => Currency.fromJson(row))
          .toList();
      log(
        "Service currency payload : ${currencyPayload.map((e) => e.toJson()).toList()}",
      );
      return currencyPayload;
    });
  }
}
