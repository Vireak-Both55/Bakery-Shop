import 'package:bakery_shop/feature/data/models/currency/currency.dart';

abstract class CurrencyRepository {
  Stream<List<Currency>> fetchAllCurrencies();
}