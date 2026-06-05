import 'package:bakery_shop/feature/data/models/size/size.dart';

abstract class SizeRepository {
  Stream<List<Size>> fetchAllSize();
}
