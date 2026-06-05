import 'package:bakery_shop/feature/data/models/payments/payment.dart';

abstract class PaymentRepository  {
  Stream<List<Payment>> fetchAllPaymentType();
}