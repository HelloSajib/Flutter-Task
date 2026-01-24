part of 'product_details_bloc.dart';

class ProductDetailsState extends Equatable {
  final String? message;
  final Status status;
  final ProductDetailsEntity? productDetailsEntity;

  const ProductDetailsState({
    required this.message,
    required this.status,
    required this.productDetailsEntity,
  });

  /// Initial state factory
  factory ProductDetailsState.initial() => const ProductDetailsState(
    message: null,
    status: Status.initial,
    productDetailsEntity: null,
  );

  /// Copy with new values
  ProductDetailsState copyWith({
    String? message,
    Status? status,
    Status? reviewStatus,
    Status? similarPaginationStatus,
    Status? sellerPaginationStatus,
    Status? reviewPaginationStatus,
    ProductDetailsEntity? productDetailsEntity,
  }) {
    return ProductDetailsState(
      message: message ?? this.message,
      status: status ?? this.status,
      productDetailsEntity: productDetailsEntity ?? this.productDetailsEntity,
    );
  }

  /// Equatable props — always last
  @override
  List<Object?> get props => [
    message,
    status,
    productDetailsEntity,
  ];

}
