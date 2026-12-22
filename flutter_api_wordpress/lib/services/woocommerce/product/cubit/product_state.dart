part of 'product_cubit.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {}

class ProductError extends ProductState {}

class ProductFilteredState extends ProductState {
  final List<ProductModel> filteredProducts;

  ProductFilteredState(this.filteredProducts);
}
