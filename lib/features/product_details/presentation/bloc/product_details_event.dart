import 'package:equatable/equatable.dart';

sealed class ProductDetailsEvent extends Equatable{}

class GetProductDetails extends ProductDetailsEvent{

  final String slug;
  GetProductDetails({required this.slug});

  @override
  List<Object?> get props => [
    slug
  ];

}