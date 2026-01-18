import 'package:trust_task/features/products/data/models/product_addons_model.dart';
import 'package:trust_task/features/products/data/models/product_details_model.dart';

abstract class ProductRepository {
  Future<ProductDetailModel> getProductById(int id);
  Future<ProductAddonsModel> getProductAddons(int productId);
}
