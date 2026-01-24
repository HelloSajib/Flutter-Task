
import 'package:equatable/equatable.dart';

sealed class ProductsEvent extends Equatable{}


class GetProducts extends ProductsEvent{
  @override
  List<Object?> get props => [];
}


class GetMoreProducts extends ProductsEvent{
  @override
  List<Object?> get props => [];
}






