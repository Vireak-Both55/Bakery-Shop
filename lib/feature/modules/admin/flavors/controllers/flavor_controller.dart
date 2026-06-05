import 'dart:async';
import 'dart:developer';

import 'package:bakery_shop/feature/cores/services/flavors/flavor_service.dart';
import 'package:bakery_shop/feature/data/models/flavor/flavor.dart';
import 'package:get/get.dart';

class FlavorController extends GetxController {
final _flavorService = Get.find<FlavorService>(); 
  final flavors = <Flavor>[].obs;
  final selectedFlavor = Rxn(); 
  StreamSubscription? _subFlavor;
  @override
  void onInit() {
    super.onInit();
    _listenFlavor();
  }

  void selectFlavor(Flavor flavor) {
    selectedFlavor.value = flavor;
  }

  void _listenFlavor(){
    _subFlavor?.cancel();
    try {
      _subFlavor = _flavorService.fetchAllFlavor().listen((data){
        flavors.value = data;
        log("Controller flavor listen : ${data.map((e)=>e.toJson()).toList()}");
        data.map((e)=>e.toJson()).toList();
      });
    } catch (e) {
         log("Controller flavor listen error : ${e.toString()}");
    }
  }
}