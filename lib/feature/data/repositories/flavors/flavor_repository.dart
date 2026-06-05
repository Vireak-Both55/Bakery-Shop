import 'package:bakery_shop/feature/data/models/flavor/flavor.dart';

abstract class FlavorRepository {
  Stream<List<Flavor>> fetchAllFlavor();
}