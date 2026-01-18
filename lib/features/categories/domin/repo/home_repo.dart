import 'package:trust_task/features/categories/domin/entities/category.dart';

abstract class HomeRepository {
  Future<List<Category>> getCategoriesWithMeals();
}
