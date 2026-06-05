import 'dart:async';
import 'dart:developer';
import 'package:bakery_shop/feature/data/models/durations/food_duration.dart';
import 'package:bakery_shop/feature/cores/services/durations/duration_service.dart';
import 'package:get/get.dart';

class DurationController extends GetxController {
  final _durationService = Get.find<DurationService>();
  final durations = <FoodDuration>[].obs;
  final selectedDuration = Rxn<FoodDuration>();
  final durationValue = 0.0.obs;
  StreamSubscription? _subDuration;

  @override
  void onInit() {
    super.onInit();
    _listenDuration();
  }

  void _listenDuration() {
    _subDuration?.cancel();
    try {
      _subDuration = _durationService.fetchAllDuration().listen((data) {
        durations.value = data;
        // log(
        //   "Controller duration listen : ${data.map((e) => e.toJson()).toList()}",
        // );
      });
    } catch (e) {
      log("Controller duration listen error: $e");
    }
  }

  void selectDuration(FoodDuration duration) {
    selectedDuration.value = duration;
    durationValue.value = duration.durationInMin.toDouble();
  }

  // double getMinDuration(List<Duration> list) {
  //   if (list.isEmpty) return 0.0;
  //   return list
  //       .map((e) => e.durationInMin)
  //       .reduce((a, b) => a < b ? a : b)
  //       .toDouble();
  // }

  // double getMaxDuration(List<Duration> list) {
  //   if (list.isEmpty) return 100.0;
  //   return list
  //       .map((e) => e.durationInMin)
  //       .reduce((a, b) => a > b ? a : b)
  //       .toDouble();
  // }
}
