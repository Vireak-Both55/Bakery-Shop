import 'dart:developer';

import 'package:bakery_shop/feature/data/models/flavor/flavor.dart';
import 'package:bakery_shop/feature/data/repositories/flavors/flavor_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FlavorService implements FlavorRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblFlavors = "flavors";

  @override
  Stream<List<Flavor>> fetchAllFlavor() {
    return _client.from(_tblFlavors).stream(primaryKey: ["flavor_id"]).asyncMap((
      data,
    ) async {
      final flavorPayload = data.map((row) => Flavor.fromJson(row)).toList();
      log(
        "Service  payload : ${flavorPayload.map((e) => e.toJson()).toList()}",
      );
      return flavorPayload;
    });
  }

}