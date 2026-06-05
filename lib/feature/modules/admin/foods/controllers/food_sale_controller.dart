import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/foods/food_service.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:bakery_shop/feature/modules/admin/currencies/controllers/currency_controller.dart';
import 'package:bakery_shop/feature/modules/admin/sizes/controllers/size_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class FoodSaleController extends GetxController {
  final foodList = <Food>[].obs;
  final onSaleFood = false.obs;
  final isFavorite = false.obs;
  final _foodService = Get.find<FoodService>();
  final currencyController = Get.find<CurrencyController>();
  final sizeController = Get.find<SizeController>();
  RxInt selectedSizeId = 0.obs;
  RxInt selectedCurrencyId = 0.obs;
  final txtAmount = TextEditingController();
  final selectedCategoryId = Rxn<int>();
  final searchQuery = "".obs;
  StreamSubscription? _subFood;
  StreamSubscription? _subFoodById;
  final favoriteIds = <int>{}.obs;
  final bakeDate = DateTime.now().obs;
  final food = Rxn<Food>();
  StreamSubscription? _subSearch;
  final selectedFood = Rxn<Food>();
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final foodImage = "".obs;
  @override
  void onInit() {
    super.onInit();
    _listenAllFood();
    _listenFavorite();
    ever(selectedCategoryId, (_) => bindStreamFood());
    ever(searchQuery, (_) => bindSearchStream());
  
  }

  @override
  void onReady() {
    super.onReady();
    refreshFoodList();
  }

  @override
  void onClose() {
    _subFood?.cancel();
    txtAmount.dispose();
    foodList.clear();
    super.onClose();
  }

  // void loadFoodEdit(Food food) {
  //   this.food.value = food;
  //   txtAmount.text = food.amount.toString();
  //   currencyController.selectedCurrency.value = food.currencyId;
  //   sizeController.selectedSize.value = food.sizeId;
  //   bakeDate.value = DateTime.parse(food.bakeDate);
  // }

  void refreshFoodList() {
    _listenAllFood();
  }

  void clearSelectedFood() {
    food.value = null;
    txtAmount.clear();
    currencyController.selectedCurrency.value = null;
    sizeController.selectedSize.value = null;
    bakeDate.value = DateTime.now();
    onSaleFood.value = false;
  }

  Future<void> toogleFoodSale({
    required int foodId,
    required bool isOnSale,
  }) async {
    isLoading.value = true;
    try {
      await _foodService.toggleFoodSale(foodId: foodId, isOnSale: isOnSale);
      refreshFoodList();
      log(
        "Controller toggle food sale successful : foodId=$foodId, isOnSale=$isOnSale",
      );
    } catch (e) {
      Future.error(errorMessage.value = e.toString());
      log("Controller toggle food sale error : ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  Stream<Food?> getFoodById(int foodId) {
    isLoading.value = true;
    _subFoodById?.cancel();
    try {
      final foodStream = _foodService.fetchFoodById(foodId).asStream();
      _subFoodById = foodStream.listen((data) {
        food.value = data;
        txtAmount.text = data?.amount.toString() ?? '';
        currencyController.selectedCurrency.value = data?.currencies;
        sizeController.selectedSize.value = data?.sizes;
        onSaleFood.value = data?.isOnSale ?? false;
        isFavorite.value = data?.isFavorite ?? false;
      });
      isLoading.value = false;
      return foodStream;
    } catch (e) {
      log("Controller food recipe by id payload error: ${e.toString()} ");
      isLoading.value = false;
      return Stream.error(e);
    } finally {
      isLoading.value = false;
    }
  }

  void _listenFavorite() {
    _foodService.fetchAllFood().listen((data) {
      foodList.assignAll(data);
      final initialFavorites = data
          .where((f) => f.isFavorite == true)
          .map((f) => f.foodId!)
          .toList();
      favoriteIds.addAll(initialFavorites);
    });
  }

  Future<void> favoriteToogle({required Food food}) async {
    if (food.foodId == null) return;
    final foodId = food.foodId!;
    final isNowFavorite = !favoriteIds.contains(foodId);
    if (isNowFavorite) {
      favoriteIds.add(foodId);
    } else {
      favoriteIds.remove(foodId);
    }
    try {
      await _foodService.toggleFavorite(food: food, isFavorite: isNowFavorite);
    } catch (e) {
      if (isNowFavorite)
        favoriteIds.remove(foodId);
      else
        favoriteIds.add(foodId);
      log("Toggle Favorite Error: $e");
    }
  }

  void setSelectCategoryId(int? cateId) => selectedCategoryId.value = cateId;
  void updateSearch(String val) => searchQuery.value = val;

  void _listenAllFood() {
    isLoading.value = true;
    _subFood = _foodService.fetchAllFood().listen(
      (data) {
        foodList.assignAll(data);
        log("LIVE FOOD UPDATE: ${data.length}");
        isLoading.value = false;
      },
      onError: (e) {
        errorMessage.value = e.toString();
        log("STREAM ERROR: $e");
        isLoading.value = false;
      },
    );
  }

  void setFoodSale(bool value) {
    onSaleFood.value = value;
  }

  Future<void> saveFood({Food? food, int? foodRecipeId}) async {
    isLoading.value = true;
    try {
      final amount = double.parse(txtAmount.text);
      final size = sizeController.selectedSize.value as dynamic;
      final currency = currencyController.selectedCurrency.value as dynamic;
      final int? sizeId = size?.sizeId;
      final int? currencyId = currency?.currencyId;
      if (sizeId == null || currencyId == null) {
        throw Exception("Size or Currency not selected");
      }
      final foodPayload = Food(
        foodId: food?.foodId,
        foodRecipeId: foodRecipeId!,
        sizeId: sizeId,
        currencyId: currencyId,
        amount: amount,
        bakeDate: bakeDate.value.toString(),
        isOnSale: onSaleFood.value,
      );
      if (food?.foodId != null) {
        await _foodService.updateFood(foodPayload);
      } else {
        await _foodService.insertFood(foodPayload);
      }
      Get.back();
    } catch (e) {
      errorMessage.value = e.toString();
      log("Upsert error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void bindStreamFood() {
    _subFood?.cancel();
    isLoading.value = true;
    _subFood = _foodService
        .categoryFilter(cateId: selectedCategoryId.value)
        .listen(
          (data) {
            foodList.assignAll(data);
            isLoading.value = false;
          },
          onError: (e) {
            log("Stream Error: $e");
            isLoading.value = false;
          },
        );
  }

  List<Food> get searchedAndFilteredRecipes {
    final list = foodList
        .where((f) => f.foodRecipes!.category != null)
        .toList();
    if (searchQuery.value.isEmpty) {
      return list;
    }
    return list.where((food) {
      final name = food.foodRecipes!.foodName.toLowerCase();
      final query = searchQuery.value.toLowerCase();
      return name.contains(query);
    }).toList();
  }

  void bindSearchStream() {
    _subSearch?.cancel();
    _subSearch = _foodService.searchFood(query: searchQuery.value).listen((
      data,
    ) {
      foodList.assignAll(data);
      isLoading.value = false;
    });
  }

  void selectFood(Food food) {
    selectedFood.value = food;
  }
}
