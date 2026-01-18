import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trust_task/features/products/data/models/product_addons_model.dart';
import 'package:trust_task/features/products/domin/repos/product_details_repo.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final ProductRepository repository;
  ProductDetailsCubit(this.repository) : super(ProductDetailsInitial());

  Future<void> getProductDetails(int id) async {
    emit(ProductDetailsLoading());
    try {
      final product = await repository.getProductById(id);
      emit(ProductDetailsLoaded(product: product, addons: null));
    } catch (e) {
      emit(ProductDetailsError(e.toString()));
    }
  }

  Future<void> getProductDetailsAll(int id) async {
    emit(ProductDetailsLoading());
    try {
      final results = await Future.wait([
        repository.getProductById(id),
        repository.getProductAddons(id),
      ]);

      emit(
        ProductDetailsLoaded(
          product: results[0],
          addons: results[1] as ProductAddonsModel,
        ),
      );
    } catch (e) {
      emit(ProductDetailsError(e.toString()));
    }
  }
}
