import 'dart:developer';

import 'package:bakery_shop/feature/data/models/size/size.dart';
import 'package:bakery_shop/feature/data/repositories/sizes/size_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class  SizeService implements SizeRepository {
     final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblSize = "sizes";
  @override
  Stream<List<Size>> fetchAllSize() {
    return _client.from(_tblSize).stream(primaryKey: ["size_id"]).asyncMap((
      data,
    ) async {
      final sizePayload = data.map((row) => Size.fromJson(row)).toList();
      log(
        "Service size payload : ${sizePayload.map((e) => e.toJson()).toList()}",
      );
      return sizePayload;
    });  

 
  }

}