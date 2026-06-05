import 'dart:developer';

import 'package:bakery_shop/feature/data/models/categories/category.dart';
import 'package:bakery_shop/feature/data/repositories/categories/category_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CategoryService implements CategoryRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblCategory = "categories";

  @override
  Stream<List<Category>> fetchAllCategory() {
    return _client
        .from(_tblCategory)
        .stream(primaryKey: ["category_id"])
        .asyncMap((data) async {
          final categoryPayload = data
              .map((row) => Category.fromJson(row))
              .toList();
          return categoryPayload;
        });
  }

  @override
  Stream<int> countAllCategory() {
    return _client
        .from(_tblCategory)
        .stream(primaryKey: ["category_id"])
        .asyncMap((data) async {
          final categoryPayload = data
              .map((row) => Category.fromJson(row))
              .toList();
          return categoryPayload.length;
        });
  }
}
