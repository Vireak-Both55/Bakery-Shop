import 'package:bakery_shop/feature/data/models/categories/category.dart';
abstract class CategoryRepository {
  Stream<List<Category>> fetchAllCategory();
  Stream<int> countAllCategory(); 
}