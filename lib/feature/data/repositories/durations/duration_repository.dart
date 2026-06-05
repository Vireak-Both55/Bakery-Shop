import 'package:bakery_shop/feature/data/models/durations/food_duration.dart';

abstract class DurationRepository {
  Stream<List<FoodDuration>> fetchAllDuration();
}
