import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/products/data/data_source/remote_datasouce/products_remote_datasource.dart';
import 'package:fluttertask/features/products/domain/entities/category_products_entity.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';
import 'package:fluttertask/features/products/domain/repositories/products_repositories.dart';

class ProductsRepositoriesImpl implements ProductsRepositories{

  @override
  Future<Either<Failure, ProductsEntity>> getProducts() async =>
      await sl<ProductsRemoteDatasource>().getProducts();

  @override
  Future<Either<Failure, CategoryProductsEntity>> getCategoryProducts(String categoryId) async =>
      await sl<ProductsRemoteDatasource>().getCategoryProducts(categoryId);


}



