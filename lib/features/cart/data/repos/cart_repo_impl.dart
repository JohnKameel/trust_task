import 'package:trust_task/features/cart/data/datasource/cart_remote_datasource.dart';
import 'package:trust_task/features/cart/data/models/cart_model.dart';
import 'package:trust_task/features/cart/data/models/cart_req.dart';

abstract class CartRepository {
  Future<CartModel> getCart(String guestId);
  Future<void> addToCart(AddToCartRequest request);
}

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl(this.remoteDataSource);

  @override
  Future<CartModel> getCart(String guestId) async {
    try {
      final jsonResponse = await remoteDataSource.getCart(guestId);
      return CartModel.fromJson(jsonResponse);
    } catch (e) {
      throw Exception("Failed to load cart in Repository");
    }
  }

  @override
  Future<void> addToCart(AddToCartRequest request) async {
    try {
      await remoteDataSource.addToCart(request);
    } catch (e) {
      throw Exception("Failed to add to cart in Repository");
    }
  }
}
