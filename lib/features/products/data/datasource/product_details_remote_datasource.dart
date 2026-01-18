import 'package:trust_task/core/network/api_endpoints.dart';
import 'package:trust_task/core/network/dio_client.dart';

abstract class ProductRemoteDataSource {
  Future<List<dynamic>> getProductById(int id);
  Future<Map<String, dynamic>> getProductAddons(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioService apiConsumer;

  ProductRemoteDataSourceImpl(this.apiConsumer);

  @override
  Future<List<dynamic>> getProductById(int id) async {
    final response = await apiConsumer.get(ApiEndpoints.getProductDetails(id));

    if (response is List) {
      return response;
    } else {
      return response.data as List<dynamic>;
    }
  }

  @override
  Future<Map<String, dynamic>> getProductAddons(int id) async {
    final response = await apiConsumer.get(ApiEndpoints.getProductExtra(id));

    if (response is Map<String, dynamic>) {
      return response.containsKey('data') ? response['data'] : response;
    } else {
      final data = response.data;
      return data.containsKey('data') ? data['data'] : data;
    }
  }
}
