import 'package:trust_task/features/products/data/datasource/product_details_remote_datasource.dart';
import 'package:trust_task/features/products/data/models/product_addons_model.dart';
import 'package:trust_task/features/products/data/models/product_details_model.dart';
import 'package:trust_task/features/products/domin/repos/product_details_repo.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<ProductDetailModel> getProductById(int id) async {
    try {
      final response = await remoteDataSource.getProductById(id);

      if (response.isNotEmpty) {
        return ProductDetailModel.fromJson(response[0]);
      } else {
        throw Exception("No product data found");
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProductAddonsModel> getProductAddons(int id) async {
    try {
      final response = await remoteDataSource.getProductAddons(id);
      return ProductAddonsModel.fromJson(response);
    } catch (e) {
      print("Repo Error: $e");
      rethrow;
    }
  }
}
