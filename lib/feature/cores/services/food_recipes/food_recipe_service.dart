import 'dart:developer';
import 'dart:io';

import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:bakery_shop/feature/data/repositories/food_recipes/food_recipe_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FoodRecipeService implements FoodRecipeRepository {
  final _client = Supabase.instance.client;
  final _storage = Supabase.instance.client.storage;
  final _tblFoodRecipe = "food_recipe";
  final _buketFoodImage = "food_image";

  @override
  Future<void> deleteFoodRecipe(int foodId) async {
    final food = await _client
        .from(_tblFoodRecipe)
        .delete()
        .eq("food_recipe_id", foodId);
    log("Service food recipe delete successful : $foodId");
  }

  @override
  Stream<List<FoodRecipe>> fetchAllFoodRecipe() {
    return _client
        .from(_tblFoodRecipe)
        .stream(primaryKey: ["food_recipe_id"])
        .asyncMap((data) async {
          final enriched = await _client.from(_tblFoodRecipe).select('''
              *,
              category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
            ''');
          log(
            "Service all food recipe payload : ${enriched.map((e) => FoodRecipe.fromJson(e)).toList()}",
          );
          return enriched.map((e) => FoodRecipe.fromJson(e)).toList();
        });
  }

  @override
  Future<void> insertFoodRecipe(FoodRecipe foodRecipe) async {
    final food = await _client
        .from(_tblFoodRecipe)
        .insert(foodRecipe)
        .select()
        .maybeSingle();
    log("Service food recipe insert successful : $food");
  }

  @override
  Future<FoodRecipe?> updateFoodRecipe(FoodRecipe foodRecipe) async {
    final payload = foodRecipe.toJson();
    final editFood = await _client
        .from(_tblFoodRecipe)
        .update(payload)
        .eq("food_recipe_id", foodRecipe.foodRecipeId!)
        .select()
        .single();
    log("Service food recipe update successful : $editFood");
    log("Service food recipe ID : ${foodRecipe.foodRecipeId}");
    if (editFood != null) {
      log("Service: Food recipe updated successfully");
      return FoodRecipe.fromJson(editFood);
    }
  }

  @override
  Future<String?> uploadFoodImage(File file) async {
    final fileName = DateTime.now().microsecond;
    final path = "foods/$fileName.jpg";
    await _storage.from(_buketFoodImage).upload(path, file);
    final url = _storage.from(_buketFoodImage).getPublicUrl(path);
    return url;
  }

  @override
  Stream<FoodRecipe> fetchFoodRecipe() {
    final foodRecipe = _client
        .from(_tblFoodRecipe)
        .stream(primaryKey: ["food_recipe_id"])
        .asyncMap((data) async {
          log("Service fetch single food recipe : ${data.first.entries}");
          final foodRecipePayload = data.first;
          return FoodRecipe.fromJson(foodRecipePayload);
        });
    return foodRecipe;
  }

  @override
  Future<FoodRecipe?> fetchFoodRecipeById(int id) async {
    final foodRecipePayload = await _client
        .from(_tblFoodRecipe)
        .select('''
            *,
              category:categories(*),
              cuisine:cuisines(*),
              flavors:flavors(*),
              level:levels(*),
              duration:duration_in_min(*)
              
          ''')
        .eq('food_recipe_id', id)
        .single();
    return FoodRecipe.fromJson(foodRecipePayload);
  }

  @override
  Stream<List<FoodRecipe>> categoryFilter({int? cateId}) {
    final foodRecipePayload = _client
        .from(_tblFoodRecipe)
        .stream(primaryKey: ["food_recipe_id"]);
    if (cateId != null) {
      return foodRecipePayload.eq("category_id", cateId).asyncMap((data) async {
        final enriched = await _client
            .from(_tblFoodRecipe)
            .select('''
        *,
        category:categories(*),
        cuisine:cuisines(*),
        flavors:flavors(*),
        level:levels(*),
        duration:duration_in_min(*)
        
      ''')
            .inFilter(
              'food_recipe_id',
              data.map((e) => e['food_recipe_id']).toList(),
            );
        return enriched.map((e) => FoodRecipe.fromJson(e)).toList();
      });
    }
    return foodRecipePayload.map(
      (data) => data.map((json) => FoodRecipe.fromJson(json)).toList(),
    );
  }

  @override
  Stream<List<FoodRecipe>> searchFoodRecipe({String? query}) {
    return _client
        .from(_tblFoodRecipe)
        .stream(primaryKey: ["food_recipe_id"])
        .asyncMap((data) async {
          final enriched = await _client
              .from(_tblFoodRecipe)
              .select('*, category:categories(*)');
          final recipes = enriched.map((e) => FoodRecipe.fromJson(e)).toList();
          if (query == null || query.isEmpty) return recipes;
          return recipes
              .where(
                (food) =>
                    food.foodName.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
        });
  }
}
