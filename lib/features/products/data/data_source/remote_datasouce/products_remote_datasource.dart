import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/network/dio_client.dart';
import 'package:fluttertask/features/products/data/models/category_products_model.dart';
import 'package:fluttertask/features/products/data/models/products_model.dart';
import 'package:fluttertask/features/products/domain/entities/category_products_entity.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';

sealed class ProductsRemoteDatasource {
  Future<Either<Failure, ProductsEntity>> getProducts();
  Future<Either<Failure, CategoryProductsEntity>> getCategoryProducts(String categoryId);
}


class ProductsRemoteDatasourceImpl implements ProductsRemoteDatasource{

  @override
  Future<Either<Failure, ProductsEntity>> getProducts() async {
    try {

      Response response = await sl<DioClient>().get(ApiUrls.products);
      ProductsEntity productsEntity = ProductsModel.fromJson(response.data).toEntity();
      return Right(productsEntity);

    } catch (error, stackTrace) {
      log(
          "Products Remote DataSource: ",
          error: error,
          stackTrace: stackTrace
      );
      return Left(UnknownFailure(error.toString()));
    }
  }


  @override
  Future<Either<Failure, CategoryProductsEntity>> getCategoryProducts(String categoryId) async {
    try {

      Response response = await sl<DioClient>().get(ApiUrls.ctgProducts + categoryId);
      CategoryProductsEntity categoryProductsEntity = CategoryProductsModel.fromJson(response.data).toEntity();
      return Right(categoryProductsEntity);

    } catch (error, stackTrace) {
      log(
          "Products Remote DataSource: ",
          error: error,
          stackTrace: stackTrace
      );
      return Left(UnknownFailure(error.toString()));
    }
  }





}