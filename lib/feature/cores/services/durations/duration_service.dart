import 'dart:developer';
import 'package:bakery_shop/feature/data/models/durations/food_duration.dart';
import 'package:bakery_shop/feature/data/repositories/durations/duration_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DurationService implements DurationRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblDuration = "duration_in_min";

  @override
  Stream<List<FoodDuration>> fetchAllDuration() {
    return _client.from(_tblDuration).stream(primaryKey: ["duration_id"]).asyncMap((
      data,
    ) async {
      final durationPayload = data
          .map((row) => FoodDuration.fromJson(row))
          .toList();
      // log(
      //   "Service duration payload : ${durationPayload.map((e) => e.toJson()).toList()}",
      // );
      return durationPayload;
    });
  }
}
