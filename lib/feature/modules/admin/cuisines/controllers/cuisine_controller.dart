import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/cuisines/cuisine_service.dart';
import 'package:bakery_shop/feature/data/models/cuisines/cuisine.dart';
import 'package:get/get.dart';

class CuisineController extends GetxController {
final _cusineService = Get.find<CuisineService>(); 
  final cusines = <Cuisine>[].obs;
  final selectedCusine = Rxn(); 
  StreamSubscription? _subCuisine;
  @override
  void onInit() {
    super.onInit();
    _listenCuisine();
  }

  void selectCuisine(Cuisine level) {
    selectedCusine.value = level;
  }

  void _listenCuisine(){
    _subCuisine?.cancel();
    try {
      _subCuisine = _cusineService.fetchAllCuisin().listen((data){
        cusines.value = data;
        log("Controller cuisine listen : ${data.map((e)=>e.toJson()).toList()}");
        data.map((e)=>e.toJson()).toList();
      });
    } catch (e) {
         log("Controller cuisine listen error : ${e.toString()}");
    }
  }
}