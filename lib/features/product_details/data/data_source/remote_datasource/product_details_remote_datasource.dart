import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/network/dio_client.dart';
import 'package:fluttertask/features/product_details/data/models/product_details_model.dart';
import 'package:fluttertask/features/product_details/domain/entities/product_details_entity.dart';

sealed class ProductDetailsRemoteDatasource {
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails({required String slug});
}


class ProductDetailsRemoteDatasourceImpl implements ProductDetailsRemoteDatasource {

  @override
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails({required String slug}) async {
    try {
      Response response = await sl<DioClient>().get(
          "${ApiUrls.products}/$slug");
      ProductDetailsEntity productDetailsEntity = ProductDetailsModel.fromJson(
          response.data).toEntity();
      return Right(productDetailsEntity);
    } catch (error, stackTrace) {
      log(
          "Product Details Remote DataSource: ",
          error: error,
          stackTrace: stackTrace
      );
      return Left(UnknownFailure(error.toString()));
    }
  }

}