import 'dart:developer';

import 'package:bakery_shop/feature/data/models/levels/level.dart';
import 'package:bakery_shop/feature/data/repositories/levels/level_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LevelService implements LevelRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblCategory = "levels";

  @override
  Stream<List<Level>> fetchAllLevel() {
    return _client.from(_tblCategory).stream(primaryKey: ["level_id"]).asyncMap((
      data,
    ) async {
      final levelPayload = data.map((row) => Level.fromJson(row)).toList();
      // log(
      //   "Service level payload : ${levelPayload.map((e) => e.toJson()).toList()}",
      // );
      return levelPayload;
    });
  }
}
