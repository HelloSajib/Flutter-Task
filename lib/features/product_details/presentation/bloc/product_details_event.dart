import 'package:equatable/equatable.dart';

sealed class ProductDetailsEvent extends Equatable{}

class GetProductDetails extends ProductDetailsEvent{

  final String productId;
  GetProductDetails({required this.productId});

  @override
  List<Object?> get props => [
    productId
  ];

}