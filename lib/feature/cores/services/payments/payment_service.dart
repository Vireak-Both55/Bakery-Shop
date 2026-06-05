import 'dart:developer';

import 'package:bakery_shop/feature/data/models/payments/payment.dart';
import 'package:bakery_shop/feature/data/repositories/payments/payment_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PaymentService implements PaymentRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblPaymentTypes = "payment_types";

  @override
  Stream<List<Payment>> fetchAllPaymentType() {
    return _client
        .from(_tblPaymentTypes)
        .stream(primaryKey: ["payment_type_id"])
        .asyncMap((data) async {
          final paymentPayload = data
              .map((row) => Payment.fromJson(row))
              .toList();
          log(
            "Service paymentType payload : ${paymentPayload.map((e) => e.toJson()).toList()}",
          );
          return paymentPayload;
        });
  }
}
