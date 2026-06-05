import 'dart:async';
import 'dart:developer';
import 'package:bakery_shop/feature/cores/services/foods/food_service.dart';
import 'package:bakery_shop/feature/data/models/food/food.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  final _foodService = Get.find<FoodService>();
  final selectedCategoryId = Rxn<int>();
  final searchQuery = "".obs;
  StreamSubscription? _subFood;
  StreamSubscription? _subSearch;
  final favoriteIds = <int>{}.obs;
  final isLoading = false.obs;
  final foodList = <Food>[].obs;


  @override
  void onInit() {
  super.onInit();
  ever(selectedCategoryId, (_) => bindStreamFood());
  ever(searchQuery, (_) => bindSearchStream());
  _listenFavorite();
  }

  void setSelectCategoryId(int? cateId) => selectedCategoryId.value = cateId;
  void updateSearch(String val) => searchQuery.value = val;
    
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
}