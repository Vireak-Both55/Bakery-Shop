import 'package:bakery_shop/feature/data/models/categories/category.dart';
import 'package:bakery_shop/feature/data/models/cuisines/cuisine.dart';
import 'package:bakery_shop/feature/data/models/flavor/flavor.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/data/models/levels/level.dart';
import 'package:bakery_shop/feature/data/models/durations/food_duration.dart';
import 'package:bakery_shop/feature/data/models/profiles/profile.dart';

class FoodRecipe {
  final int? foodRecipeId;
  final String? foodRecipeUuId;
  final int categoryId;
  final int levelId;
  final int durationId;
  final int flavorId;
  final int cuisineId;
  final String foodName;
  final String? description;
  final String foodImage;
  final String? id;
  final Category? category;
  final Level? level;
  final FoodDuration? duration;
  final Cuisine? cuisine;
  final Flavor? flavors;
  final Profile? profile;
  final Food? food;

  FoodRecipe({
    this.foodRecipeId,
    this.foodRecipeUuId,
    required this.categoryId,
    required this.levelId,
    required this.durationId,
    required this.flavorId,
    required this.cuisineId,
    required this.foodName,
    this.description,
    required this.id,
    this.category,
    this.level,
    this.duration,
    this.cuisine,
    this.flavors,
    this.profile,
    required this.foodImage,
    this.food,
  });

  factory FoodRecipe.fromJson(Map<String, dynamic> json) {
    return FoodRecipe(
      foodRecipeId: json["food_recipe_id"],
      foodRecipeUuId: json["recipe_uuid"],
      categoryId: json["category_id"],
      levelId: json["level_id"],
      durationId: json["duration_id"],
      flavorId: json["flavor_id"],
      cuisineId: json["cuisine_id"],
      foodName: json["food_name"],
      description: json["description"],
      id: json["id"],
      category: json["category"] != null
          ? Category.fromJson(json["category"])
          : null,
      cuisine: json["cuisine"] != null
          ? Cuisine.fromJson(json["cuisine"])
          : null,
      duration: json["duration"] != null
          ? FoodDuration.fromJson(json["duration"])
          : null,
      flavors: json["flavors"] != null
          ? Flavor.fromJson(json["flavors"])
          : null,
      level: json["level"] != null ? Level.fromJson(json["level"]) : null,
      profile: json["profile"] != null
          ? Profile.fromJson(json["profile"])
          : null,
      foodImage: json["food_image"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "food_name": foodName,
      "description": description,
      "category_id": categoryId,
      "level_id": levelId,
      "cuisine_id": cuisineId,
      "flavor_id": flavorId,
      "duration_id": durationId,
      "id": id,
      "food_image": foodImage,
    };
  }

  Map<String, dynamic> toJsonConvetor() {
    return {
      "food_name": foodName,
      "description": description,
      "category_id": categoryId,
      "level_id": levelId,
      "cuisine_id": cuisineId,
      "flavor_id": flavorId,
      "duration_id": durationId,
      "id": id,
      "food_image": foodImage,
      "category": category?.toJson(),
      "level": level?.toJson(),
      "duration": duration?.toJson(),
      "cuisine": cuisine?.toJson(),
      "flavor": flavors?.toJson(),
      "profile": profile?.toJson(),
      // "food": food?.toJson(),
    };
  }
}
