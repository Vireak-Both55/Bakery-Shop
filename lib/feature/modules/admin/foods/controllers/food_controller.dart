import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/cores/services/food_recipes/food_recipe_service.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/data/models/food_recipe/food_recipe.dart';
import 'package:bakery_shop/feature/modules/admin/categories/controllers/category_controller.dart';
import 'package:bakery_shop/feature/modules/admin/cuisines/controllers/cuisine_controller.dart';
import 'package:bakery_shop/feature/modules/admin/durations/controllers/duration_controller.dart';
import 'package:bakery_shop/feature/modules/admin/flavors/controllers/flavor_controller.dart';
import 'package:bakery_shop/feature/modules/admin/levels/controllers/level_controller.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_awesome_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class FoodController extends GetxController {
  final _foodRecipeService = Get.find<FoodRecipeService>();
  final _authService = Get.find<AuthService>();
  final cateController = Get.find<CategoryController>();
  final levelController = Get.find<LevelController>();
  final durationController = Get.find<DurationController>();
  final cuisineController = Get.find<CuisineController>();
  final flavorController = Get.find<FlavorController>();
  final txtFoodName = TextEditingController();
  final txtDescription = TextEditingController();
  final foodRecipes = <FoodRecipe>[].obs;
  final selectFood = Rxn<FoodRecipe>();
  final foodRecipe = Rxn<FoodRecipe>();
  final food = Rxn<FoodRecipe>();
  StreamSubscription? _subFoodRecipe;
  StreamSubscription? _subFoodRecipeById;
  final foodImage = "".obs;
  final imageSelectedImage = Rx<File?>(null);
  final isLoading = true.obs;
  BuildContext? context;
  @override
  void onReady() {
    super.onReady();
    _listAllFoodRecipe();
  }

  @override
  void onClose() {
    _subFoodRecipe?.cancel();
    txtFoodName.dispose();
    txtDescription.dispose();
    imageSelectedImage.value = null;
    foodImage.value = "";
    foodRecipes.clear();
    cateController.selectedCategory.value = null;
    levelController.selectedLevel.value = null;
    durationController.selectedDuration.value = null;
    cuisineController.selectedCusine.value = null;
    flavorController.selectedFlavor.value = null;
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    streamBindFoodRecipe();
    // _listAllFoodRecipe();
    // _listenFoodRecipe();
  }

  void refeshFoodRecipe() {
    _listenFoodRecipe();
  }

  void streamBindFoodRecipe() {
    foodRecipes.bindStream(foodRecipes.stream);
  }

  Future<void> clear() async {
    txtFoodName.clear();
    txtDescription.clear();
    foodImage.value = "";
    imageSelectedImage.value = null;
    foodRecipes.clear();
    cateController.selectedCategory.value = null;
    levelController.selectedLevel.value = null;
    durationController.selectedDuration.value = null;
    cuisineController.selectedCusine.value = null;
    flavorController.selectedFlavor.value = null;
  }

  void _listenFoodRecipe() async {
    _subFoodRecipe?.cancel();
    isLoading.value = true;
    try {
      _subFoodRecipe = _foodRecipeService.fetchFoodRecipe().listen((data) {
        foodRecipe.value = data;
        txtFoodName.text = data.foodName;
        txtDescription.text = data.description.toString();
        foodImage.value = data.foodImage;
        // cateController.selectCategory(data.category);
        levelController.selectedLevel(data.level);
        // durationController.selectDuration(data.duration);
        cuisineController.selectedCusine(data.cuisine);
        log("Controller fetch all food recipe payload : $data");
      });
      isLoading.value = false;
    } catch (e) {
      log("Controller fetch all food recipe payload error: ${e.toString()}");
    }
  }

  void clearImage() {
    imageSelectedImage.value = null;
    foodImage.value = "";
  }

  Future<void> loadEditFoodRecipePayload(FoodRecipe food) async {
    isLoading.value = true;
    try {
      final payload = await _foodRecipeService.fetchFoodRecipeById(
        food.foodRecipeId!,
      );
      if (payload == null) return;
      selectFood.value = payload;
      txtFoodName.text = payload!.foodName;
      txtDescription.text = payload.description ?? "";
      foodImage.value = payload.foodImage;
      imageSelectedImage.value = null;
      _assignSelections(payload);
      isLoading.value = false;
    } catch (e) {
      log("Get by id error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _assignSelections(FoodRecipe food) {
    cateController.selectedCategory.value = cateController.categories
        .firstWhereOrNull((c) => c.categoryId == food.categoryId);
    levelController.selectedLevel.value = levelController.levels
        .firstWhereOrNull((l) => l.levelId == food.levelId);
    durationController.selectedDuration.value = durationController.durations
        .firstWhereOrNull((d) => d.durationId == food.durationId);
    cuisineController.selectedCusine.value = cuisineController.cusines
        .firstWhereOrNull((c) => c.cuisineId == food.cuisineId);
    flavorController.selectedFlavor.value = flavorController.flavors
        .firstWhereOrNull((f) => f.flavorId == food.flavorId);
  }

  void _listAllFoodRecipe() async {
    _subFoodRecipe?.cancel();
    isLoading.value = true;
    try {
      _subFoodRecipe = _foodRecipeService.fetchAllFoodRecipe().listen((data) {
        foodRecipes.assignAll(data);
        log(
          "Controller fetch all food recipe payload : ${data.map((e) => e.toJsonConvetor())}",
        );
      });
      isLoading.value = false;
    } catch (e) {
      log("Controller fetch all food recipe payload error: ${e.toString()}");
    }
  }

  void setFoodRecipeImage(File file) {
    imageSelectedImage.value = file;
  }

  Future<void> saveFoodRecipe({int? foodRecipeId}) async {
    if (isLoading.value) return;
    isLoading.value = true;
    try {
      final userId = _authService.currentUser!.id;
      final foodName = txtFoodName.text.trim();
      final description = txtDescription.text.trim();
      final category = cateController.selectedCategory.value;
      final level = levelController.selectedLevel.value;
      final duration = durationController.selectedDuration.value;
      final cuisine = cuisineController.selectedCusine.value;
      final flavor = flavorController.selectedFlavor.value;

      if (category == null ||
          level == null ||
          duration == null ||
          cuisine == null ||
          flavor == null ||
          foodName.isEmpty) {
        Get.snackbar(
          "Required Fields",
          "Please complete the form and select all options.",
        );
        return;
      }
      String finalImageUrl = foodImage.value;
      if (imageSelectedImage.value != null) {
        final uploadedUrl = await _foodRecipeService.uploadFoodImage(
          imageSelectedImage.value!,
        );
        if (uploadedUrl != null) {
          finalImageUrl = uploadedUrl;
        }
      }
      if (finalImageUrl.isEmpty) {
        Get.snackbar("Image Required", "Please select a photo for the recipe.");
        return;
      }
      final recipePayload = FoodRecipe(
        foodRecipeId: foodRecipeId,
        foodName: foodName,
        description: description,
        categoryId: category.categoryId,
        levelId: level.levelId,
        durationId: duration.durationId as int,
        flavorId: flavor.flavorId,
        cuisineId: cuisine.cuisineId,
        id: userId,
        foodImage: finalImageUrl,
      );
      if (foodRecipeId == null) {
        await _foodRecipeService.insertFoodRecipe(recipePayload);
      } else {
        await _foodRecipeService.updateFoodRecipe(recipePayload);
      }
      await TAwesomeDialog.successfulDialog(
        description: foodRecipeId == null
            ? TText.foodAddSuccess
            : "Recipe updated successfully!",
        title: TText.foodTitleSuccess,
      );
      await clear();
      log("Save Successful: $recipePayload");
      isLoading.value = false;
      Get.back();
    } catch (e) {
      log("Controller save error: $e");
      Get.snackbar("System Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Stream<List<FoodRecipe>> getAllFoodRecipe() {
    try {
      final foodRecipeList = _foodRecipeService.fetchAllFoodRecipe();
      log("Controller food recipe all payload : $foodRecipeList");
      return foodRecipeList;
    } catch (e) {
      log("Controller food recipe all payload error: ${e.toString()} ");
      return Stream.error(e);
    }
  }

  Stream<FoodRecipe?> getFoodRecipeById(int foodId) {
    isLoading.value = true;
    _subFoodRecipeById?.cancel();
    try {
      final foodRecipeStream = _foodRecipeService
          .fetchFoodRecipeById(foodId)
          .asStream();
      _subFoodRecipeById = foodRecipeStream.listen((data) {
        food.value = data;
      });
      isLoading.value = false;
      return foodRecipeStream;
    } catch (e) {
      log("Controller food recipe by id payload error: ${e.toString()} ");
      isLoading.value = false;
      return Stream.error(e);
    } finally {
      isLoading.value = false;
    }
  }
}
