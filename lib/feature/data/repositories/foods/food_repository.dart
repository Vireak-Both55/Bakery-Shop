import 'package:bakery_shop/feature/data/models/food/food.dart';
abstract class FoodRepository {
  Stream<List<Food>> fetchAllFood();
  Future<Food?>fetchFoodById(int id);
  Future<void> upsertFood({Food? food});
  Future<void> toggleFoodSale({required int foodId, required bool isOnSale});
  Future<void> insertFood(Food food);
  Future<Food?> updateFood(Food food );
  Future<void> toggleFavorite({required Food food,required  bool isFavorite});
  Stream<List<Food>> searchFood({String? query});
  Stream<List<Food>> categoryFilter({int? cateId});
}