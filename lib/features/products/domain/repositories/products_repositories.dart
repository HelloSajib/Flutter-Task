import 'package:dartz/dartz.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/products/domain/entities/category_products_entity.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';

abstract class ProductsRepositories {
  Future<Either<Failure, ProductsEntity>> getProducts();
  Future<Either<Failure, CategoryProductsEntity>> getCategoryProducts(String categoryId);
}


