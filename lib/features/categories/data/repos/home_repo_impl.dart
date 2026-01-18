import 'package:trust_task/features/categories/data/datasource/home_remote_datasource.dart';
import 'package:trust_task/features/categories/domin/entities/category.dart';
import 'package:trust_task/features/categories/domin/repo/home_repo.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Category>> getCategoriesWithMeals() async {
    try {
      return await remoteDataSource.getCategoriesWithMeals();
    } catch (e) {
      throw Exception('Error fetching categories with meals: $e');
    }
  }
}
