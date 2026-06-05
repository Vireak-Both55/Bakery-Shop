import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/categories/category_service.dart';
import 'package:bakery_shop/feature/data/models/categories/category.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  final _categoryService = Get.find<CategoryService>();
  final categories = <Category>[].obs;
  final selectedCategory = Rxn();
  final countCategories = 0.obs;
  StreamSubscription? _subCategories;
  StreamSubscription? _subCountCategories;
  @override
  void onInit() {
    super.onInit();
    _listenCategories();
    _listenCountCategory();
  }

  void selectCategory(Category cat) {
    selectedCategory.value = cat;
  }

  void _listenCategories() {
    _subCategories?.cancel();
    try {
      _subCategories = _categoryService.fetchAllCategory().listen((data) {
        categories.value = data;
        // log("Controller category payload : ${data.map((e) => e.toJson())}");
        data.map((e) => e.toJson()).toList();
      });
    } catch (e) {
      log("Controller category listen error : ${e.toString()}");
    }
  }

  Stream<List<Category>> getAllCategory() {
    try {
      final categories = _categoryService.fetchAllCategory();
      log(
        "Controller fetch categories : ${categories.map((event) => event.toList())}",
      );
      return categories;
    } catch (e) {
      return Stream.error(e);
    }
  }

  void _listenCountCategory() {
    try {
      _subCountCategories = _categoryService.countAllCategory().listen((data) {
        countCategories.value = data;
      });
      log("Controller categories count : ${countCategories.value}");
    } catch (e) {
      log("Controller categories fail to count : ${e.toString()}");
    }
  }
}
