import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/foods/food_service.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:get/get.dart';

class FoodClientController extends GetxController {
  final _foodService = Get.find<FoodService>();
  final foodList = <Food>[].obs;
  final isLoading = false.obs;
  final food = Rxn<Food>();
  final errorMessage = "".obs;
  final selectedCategoryId = Rxn<int>();
  final searchQuery = "".obs;
  StreamSubscription? _subFood;
  StreamSubscription? _subSearch;

  @override
  void onInit() {
    super.onInit();
    _listenAllFood();
   ever(selectedCategoryId, (_) => bindStreamFood());
  ever(searchQuery, (_) => bindSearchStream());
  
  }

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

  void setSelectCategoryId(int? cateId) => selectedCategoryId.value = cateId;
  void updateSearch(String val) => searchQuery.value = val;
  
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
}
