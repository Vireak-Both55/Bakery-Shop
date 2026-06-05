import 'package:get/get.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;
  final imageBanner = [
    "assets/banner_images/banner1.png",
    "assets/banner_images/banner2.png",
  ].obs;

  void updateBannerIndex(int index) {
    currentIndex.value = index;
  }
}
