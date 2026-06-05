import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/levels/level_service.dart';
import 'package:bakery_shop/feature/data/models/levels/level.dart';
import 'package:get/get.dart';

class LevelController extends GetxController {
  final _levelService = Get.find<LevelService>(); 
  final levels = <Level>[].obs;
  final selectedLevel = Rxn(); 
  StreamSubscription? _subLevel;
  @override
  void onInit() {
    super.onInit();
    _listenLevel();
  }

  void selectLevel(Level level) {
    selectedLevel.value = level;
  }

  void _listenLevel(){
    _subLevel?.cancel();
    try {
      _subLevel = _levelService.fetchAllLevel().listen((data){
        levels.value = data;
        // log("Controller level listen : ${data.map((e)=>e.toJson()).toList()}");
        data.map((e)=>e.toJson()).toList();
      });
    } catch (e) {
         log("Controller level listen error : ${e.toString()}");
    }
  }
}