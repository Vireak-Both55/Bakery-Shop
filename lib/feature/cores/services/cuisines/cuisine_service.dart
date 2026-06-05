import 'dart:developer';

import 'package:bakery_shop/feature/data/models/cuisines/cuisine.dart';
import 'package:bakery_shop/feature/data/repositories/cuisines/cuisine_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CuisineService implements CuisineRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblCuisine = "cuisines";

  @override
  Stream<List<Cuisine>> fetchAllCuisin() {
    return _client.from(_tblCuisine).stream(primaryKey: ["cuisine_id"]).asyncMap((
      data,
    ) async {
      final cuisinePayload = data
          .map((row) => Cuisine.fromJson(row))
          .toList();
      log(
        "Service cuisine payload : ${cuisinePayload.map((e) => e.toJson()).toList()}",
      );
      return cuisinePayload;
    });
  }

}