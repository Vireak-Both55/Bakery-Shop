import 'package:bakery_shop/feature/data/models/levels/level.dart';

abstract class LevelRepository {
  Stream<List<Level>> fetchAllLevel();
}