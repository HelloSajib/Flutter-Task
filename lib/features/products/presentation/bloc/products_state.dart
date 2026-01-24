
part of 'products_bloc.dart';


class ProductsState extends Equatable {
  final String? message;
  final Status status;
  final Status paginationStatus;
  final List<Product>? products;
  final List<CategoryProduct>? categoryProducts;
  final ProductsEntity? productsEntity;
  final CategoryProductsEntity? categoryProductsEntity;

  const ProductsState({
    required this.message,
    required this.status,
    required this.paginationStatus,
    required this.products,
    required this.categoryProducts,
    required this.productsEntity,
    required this.categoryProductsEntity
  });

  /// Initial state factory
  factory ProductsState.initial() => const ProductsState(
    message: null,
    status: Status.initial,
    paginationStatus: Status.initial,
    productsEntity: null,
    categoryProductsEntity: null,
    products: null,
    categoryProducts: null
  );

  /// Copy with new values
  ProductsState copyWith({
    String? message,
    Status? status,
    Status? paginationStatus,
    List<Product>? products,
    ProductsEntity? productsEntity,
    List<CategoryProduct>? categoryProducts,
    CategoryProductsEntity? categoryProductsEntity
  }) {
    return ProductsState(
      message: message ?? this.message,
      status: status ?? this.status,
      paginationStatus: paginationStatus ?? this.paginationStatus,
      products: products ?? this.products,
      productsEntity: productsEntity ?? this.productsEntity,
      categoryProducts: categoryProducts ?? this.categoryProducts,
      categoryProductsEntity: categoryProductsEntity ?? this.categoryProductsEntity
    );
  }

  /// Equatable props — always last
  @override
  List<Object?> get props => [
    message,
    status,
    products,
    paginationStatus,
    productsEntity,
    categoryProducts,
    categoryProductsEntity
  ];

}


