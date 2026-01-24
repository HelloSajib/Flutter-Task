
import 'package:equatable/equatable.dart';

sealed class ProductsEvent extends Equatable{}


class GetProducts extends ProductsEvent{
  @override
  List<Object?> get props => [];
}


class GetCategoryProducts extends ProductsEvent{

  final String categoryId;
  GetCategoryProducts({required this.categoryId});

  @override
  List<Object?> get props => [];
}






