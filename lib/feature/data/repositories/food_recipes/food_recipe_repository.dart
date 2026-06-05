import 'dart:io';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';

abstract class FoodRecipeRepository {
  Stream<List<FoodRecipe>> fetchAllFoodRecipe();
  Stream<FoodRecipe> fetchFoodRecipe();
  Future<void> insertFoodRecipe(FoodRecipe foodRecipe);
  Future<FoodRecipe?> updateFoodRecipe(FoodRecipe foodRecipe);
  Future<void> deleteFoodRecipe(int foodId);
  Future<String?> uploadFoodImage(File file);
  Future<FoodRecipe?> fetchFoodRecipeById(int foodRecipeId);
  Stream<List<FoodRecipe>> searchFoodRecipe({String? query});
  Stream<List<FoodRecipe>> categoryFilter({int? cateId});
}