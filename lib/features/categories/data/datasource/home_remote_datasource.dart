import 'package:flutter/foundation.dart' show compute;
import 'package:trust_task/core/network/api_endpoints.dart';
import 'package:trust_task/core/network/dio_client.dart';
import 'package:trust_task/features/categories/domin/entities/category.dart';

abstract class HomeRemoteDataSource {
  Future<List<Category>> getCategoriesWithMeals();
}

List<Category> parseCategories(dynamic responseBody) {
  final List<dynamic> data = responseBody;

  return data.map((json) => Category.fromJson(json)).toList();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioService apiConsumer;
  HomeRemoteDataSourceImpl(this.apiConsumer);

  @override
  Future<List<Category>> getCategoriesWithMeals() async {
    try {
      final response = await apiConsumer.get(ApiEndpoints.getCategories);

      if (response is List) {
        return await compute(parseCategories, response);
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      rethrow;
    }
  }
}
