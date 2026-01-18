import 'package:trust_task/core/network/api_endpoints.dart';
import 'package:trust_task/core/network/dio_client.dart';
import 'package:trust_task/core/user_data/user_model.dart';

abstract class UserRepository {
  Future<UserModel> getUser();
  Future<void> initUserCart(String guestId);
}

class UserRepositoryImpl implements UserRepository {
  final DioService apiService;

  UserRepositoryImpl(this.apiService);

  @override
  Future<UserModel> getUser() async {
    try {
      final response = await apiService.get(ApiEndpoints.getGuest);
      return UserModel.fromJson(response);
    } catch (e) {
      throw Exception("Failed to fetch user: $e");
    }
  }

  @override
  Future<void> initUserCart(String guestId) async {
    try {
      await apiService.get(ApiEndpoints.getCart(guestId));
      print("Cart successfully for: $guestId");
    } catch (e) {
      throw Exception("Failed to initialize cart: $e");
    }
  }
}
