import 'package:bakery_shop/feature/data/models/currency/currency.dart';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:bakery_shop/feature/data/models/size/size.dart';

class Food {
  final int? foodId;
  final String? foodUuId;
  final int foodRecipeId;
  final int sizeId;
  final int currencyId;
  final double amount;
  final String bakeDate;
  final bool? isOnSale;
  final bool? isFavorite;
  final Size? sizes;
  final Currency? currencies;
  final FoodRecipe? foodRecipes;

  Food({
    this.foodId,
    this.foodUuId,
    required this.foodRecipeId,
    required this.sizeId,
    required this.currencyId,
    required this.amount,
    required this.bakeDate,
    this.sizes,
    this.currencies,
    this.foodRecipes,
    this.isOnSale,
    this.isFavorite,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      foodId: json['food_id'],
      foodUuId: json['food_uuid'],
      foodRecipeId: json['food_recipe_id'],
      sizeId: json['size_id'],
      currencyId: json['currency_id'],
      amount: json['amount']?.toDouble() ?? 0.00,
      bakeDate: json['bake_date'],
      sizes: json['sizes'] != null ? Size.fromJson(json['sizes']) : null,
      currencies: json['currencies'] != null
          ? Currency.fromJson(json['currencies'])
          : null,
      foodRecipes: json['foodRecipes'] != null
          ? FoodRecipe.fromJson(json['foodRecipes'])
          : null,
      isOnSale: json['is_sale'] ?? false,
      isFavorite: json["is_favorite"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'food_recipe_id': foodRecipeId,
      'size_id': sizeId,
      'currency_id': currencyId,
      'amount': amount,
      'bake_date': bakeDate,
      'is_sale': isOnSale,
      'is_favorite': isFavorite,
    };
  }
}
