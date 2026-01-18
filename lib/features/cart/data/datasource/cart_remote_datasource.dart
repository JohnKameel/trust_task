import 'package:trust_task/core/network/api_endpoints.dart';
import 'package:trust_task/core/network/dio_client.dart';
import 'package:trust_task/features/cart/data/models/cart_req.dart';

abstract class CartRemoteDataSource {
  Future<Map<String, dynamic>> getCart(String guestId);
  Future<void> addToCart(AddToCartRequest request);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final DioService apiService;

  CartRemoteDataSourceImpl(this.apiService);

  @override
  Future<Map<String, dynamic>> getCart(String guestId) async {
    final response = await apiService.get(ApiEndpoints.getCart(guestId));
    return response;
  }

  @override
  Future<void> addToCart(AddToCartRequest request) async {
    try {
      await apiService.post(ApiEndpoints.addToCart, body: request.toJson());
    } catch (e) {
      rethrow;
    }
  }
}
