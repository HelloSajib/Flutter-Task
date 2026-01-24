import 'package:dartz/dartz.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';

abstract class ProductsRepositories {
  Future<Either<Failure, ProductsEntity>> getProducts();
}