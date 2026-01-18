import 'package:equatable/equatable.dart';
import 'package:trust_task/features/products/data/models/product_addons_model.dart';

abstract class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object?> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsLoaded extends ProductDetailsState {
  final dynamic product;
  final ProductAddonsModel? addons;

  ProductDetailsLoaded({required this.product, this.addons});
}

class ProductDetailsError extends ProductDetailsState {
  final String message;

  const ProductDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
