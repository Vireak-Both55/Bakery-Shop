import 'package:bakery_shop/feature/data/models/cuisines/cuisine.dart';

abstract class CuisineRepository {
  Stream<List<Cuisine>> fetchAllCuisin();
}