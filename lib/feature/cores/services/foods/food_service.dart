import 'dart:developer';

import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/data/repositories/foods/food_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FoodService implements FoodRepository {
  final _client = Supabase.instance.client;
  // final _storage = Supabase.instance.client.storage;
  final _tblFood = "foods";
  // final _buketFoodImage = "food_image";

  @override
  Stream<List<Food>> fetchAllFood() {
    return _client.from(_tblFood).stream(primaryKey: ["food_id"]).asyncMap((
      data,
    ) async {
      final enriched = await _client.from(_tblFood).select('''
              *,
              sizes:sizes(*),
              currencies:currency_type(*),
              foodRecipes:food_recipe(*,category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
              )
            ''');
      log(
        "Service all food payload : ${enriched.map((e) => Food.fromJson(e)).toList()}",
      );
      return enriched.map((e) => Food.fromJson(e)).toList();
    });
  }

  @override
  Future<Food?> fetchFoodById(int id) async {
    final foodPayload = await _client
        .from(_tblFood)
        .select('''
          *,
          sizes:sizes(*),
          currencies:currency_type(*),
          foodRecipes:food_recipe(
          *,category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
              )
        ''')
        .eq("food_id", id)
        .maybeSingle();
    log("Service fetch food by id payload : $foodPayload");
    return foodPayload != null ? Food.fromJson(foodPayload) : null;
  }

  @override
  Future<void> upsertFood({Food? food}) async {
    final foodPayload = food!.toJson();
    if (food.foodId != null) {
      foodPayload['food_id'] = food.foodId;
    }
    final insertedFood = await _client
        .from(_tblFood)
        .upsert(foodPayload, onConflict: "food_id")
        .select(
          '*, sizes:sizes(*), currencies:currency_type(*), foodRecipes:food_recipe(*,category:categories(*))',
        )
        .maybeSingle();
    log("Service food upsert successful : $insertedFood");
  }

  @override
  Future<void> toggleFoodSale({
    required int foodId,
    required bool isOnSale,
  }) async {
    final updatedFood = await _client
        .from(_tblFood)
        .update({'is_sale': isOnSale})
        .eq('food_id', foodId)
        .select(
          '*, sizes:sizes(*), currencies:currency_type(*), foodRecipes:food_recipe(*,category:categories(*))',
        )
        .maybeSingle();
    log("Service toggle food sale successful : $updatedFood");
  }

  @override
  Future<void> insertFood(Food food) async {
    final foodPayload = food.toJson();
    final newFood = await _client
        .from(_tblFood)
        .insert(foodPayload)
        .select()
        .maybeSingle();
    log("Service: Food insert successfully : $newFood");
  }

  @override
  Future<Food?> updateFood(Food food) async {
    final foodPayload = food.toJson();
    final updateFood = await _client
        .from(_tblFood)
        .update(foodPayload)
        .eq("food_id", food.foodId!)
        .select()
        .maybeSingle();
    if (updateFood != null) {
      log("Service: Food updated successfully : $updateFood");
      return Food.fromJson(updateFood);
    } else {
      return null;
    }
  }

  @override
  Future<void> toggleFavorite({
    required Food food,
    required bool isFavorite,
  }) async {
    final updateFavorite = await _client
        .from(_tblFood)
        .update({"is_favorite": isFavorite})
        .eq("food_id", food.foodId!)
        .select()
        .maybeSingle();
    log("Service  favorite is update : $updateFavorite");
  }

  @override
  Stream<List<Food>> categoryFilter({int? cateId}) {
    final baseStream = _client.from(_tblFood).stream(primaryKey: ["food_id"]);
    return baseStream.asyncMap((data) async {
      if (data.isEmpty) return [];
      var query = _client.from(_tblFood).select('''
      *,
      sizes:sizes(*),
      currencies:currency_type(*),
      foodRecipes:food_recipe(
        *,
        category:categories(*),
        cuisine:cuisines(*),
        flavors:flavors(*),
        level:levels(*),
        duration:duration_in_min(*)
      )
    ''');
      if (cateId != null) {
        query = _client
            .from(_tblFood)
            .select('''
        *,
        sizes:sizes(*),
        currencies:currency_type(*),
        foodRecipes:food_recipe!inner(
          *,
          category:categories(*),
          cuisine:cuisines(*),
          flavors:flavors(*),
          level:levels(*),
          duration:duration_in_min(*)
        )
      ''')
            .eq('food_recipe.category_id', cateId);
      }

      final List<dynamic> ids = data.map((e) => e['food_id']).toList();
      final enriched = await query.inFilter('food_id', ids);
      return enriched.map((e) => Food.fromJson(e)).toList();
    });
  }

  @override
  Stream<List<Food>> searchFood({String? query}) {
    return _client.from(_tblFood).stream(primaryKey: ["food_id"]).asyncMap((
      data,
    ) async {
      if (data.isEmpty) return [];
      final List<dynamic> ids = data.map((e) => e['food_id']).toList();
      final selectClause = query != null && query.trim().isNotEmpty
          ? '''
            *,
            sizes:sizes(*),
            currencies:currency_type(*),
            foodRecipes:food_recipe!inner(
              *,
              category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
            )
          '''
          : '''
            *,
            sizes:sizes(*),
            currencies:currency_type(*),
            foodRecipes:food_recipe(
              *,
              category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
            )
          ''';
      var enrichedQuery = _client
          .from(_tblFood)
          .select(selectClause)
          .inFilter('food_id', ids);
      if (query != null && query.trim().isNotEmpty) {
        enrichedQuery = enrichedQuery.ilike(
          'food_recipe.food_name',
          '%$query%',
        );
      }

      final enriched = await enrichedQuery;
      return enriched.map((e) => Food.fromJson(e)).toList();
    });
  }
}
