import 'dart:async';
import 'dart:developer';
import 'package:bakery_shop/feature/cores/services/food_recipes/food_recipe_service.dart';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_awesome_dialog.dart';
import 'package:get/get.dart';

class ViewFoodController extends GetxController {
  final _foodRecipeService = Get.find<FoodRecipeService>();
  final foodRecipes = <FoodRecipe>[].obs;
  final foodRecipe = Rxn<FoodRecipe>();
  final searchQuery = "".obs;
  final isLoading = true.obs;
  StreamSubscription? _subFoodRecipe;
  StreamSubscription? _subSearch;
  final selectedCategoryId = Rxn<int>();

  @override
  void onInit() {
    super.onInit();
    ever(searchQuery, (_) => bindSearchStream());
    ever(selectedCategoryId, (_) => bindStreamFoodRecipe());
    bindStreamFoodRecipe();
    bindSearchStream();
    _listAllFoodRecipe();
  }

  @override
  void onReady() {
    super.onReady();
    refreshAllFoodRecipe();
  }

  @override
  void onClose() {
    _subFoodRecipe?.cancel();
    super.onClose();
  }

  void refreshViewFood() {
    _listAllFoodRecipe();
  }

  void refreshAllFoodRecipe() {
    _listAllFoodRecipe();
  }

  void bindStreamFoodRecipe() {
    _subFoodRecipe?.cancel();
    isLoading.value = true;
    _subFoodRecipe = _foodRecipeService
        .categoryFilter(cateId: selectedCategoryId.value)
        .listen(
          (data) {
            foodRecipes.assignAll(data);
            isLoading.value = false;
          },
          onError: (e) {
            log("Stream Error: $e");
            isLoading.value = false;
          },
        );
  }

  void setSelectCategoryId(int? cateId) => selectedCategoryId.value = cateId;
  void updateSearch(String val) => searchQuery.value = val;

  List<FoodRecipe> get searchedAndFilteredRecipes {
    final list = foodRecipes.where((f) => f.category != null).toList();
    if (searchQuery.value.isEmpty) {
      return list;
    }
    return list.where((food) {
      final name = food.foodName.toLowerCase();
      final query = searchQuery.value.toLowerCase();
      return name.contains(query);
    }).toList();
  }

  void bindSearchStream() {
    _subSearch?.cancel();
    _subSearch = _foodRecipeService
        .searchFoodRecipe(query: searchQuery.value)
        .listen((data) {
          foodRecipes.assignAll(data);
          isLoading.value = false;
        });
  }

  void _listAllFoodRecipe() async {
    _subFoodRecipe?.cancel();
    isLoading.value = true;
    try {
      _subFoodRecipe = _foodRecipeService.fetchAllFoodRecipe().listen((data) {
        foodRecipes.assignAll(data);
        isLoading.value = false;
        log(
          "Controller fetch all food recipe payload : ${data.map((e) => e.toJsonConvetor())}",
        );
      });
      isLoading.value = false;
    } catch (e) {
      log("Controller fetch all food recipe payload error: ${e.toString()}");
    }
  }
  

  Future<void> deleteFoodRecipe(FoodRecipe food) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      if (Get.context == null) return;
      await TAwesomeDialog.confirmationDeleteDialog(
        context: Get.context!,
        name: food.foodName,
        onConfirm: () async {
          if (food.foodRecipeId != null) {
            await _foodRecipeService.deleteFoodRecipe(food.foodRecipeId!);
            foodRecipes.removeWhere(
              (item) => item.foodRecipeId == food.foodRecipeId,
            );
            log("Controller: Deleted ${food.foodName}");
          }
          isLoading.value = false;
        },
      );
      isLoading.value = false;
    } catch (e) {
      log("Controller food recipe delete error: $e");
      isLoading.value = false;
    } finally {
      isLoading.value = false;
    }
  }
}
