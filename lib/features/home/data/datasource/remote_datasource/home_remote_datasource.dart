import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/network/dio_client.dart';
import 'package:fluttertask/features/home/data/models/home_data_model.dart';
import 'package:fluttertask/features/home/domain/entities/home_data_entity.dart';

sealed class HomeRemoteDatasource {
  Future<Either<Failure, HomeDataEntity>> getHomeData();
}


class HomeRemoteDatasourceImpl extends HomeRemoteDatasource{

  @override
  Future<Either<Failure, HomeDataEntity>> getHomeData() async {
    try {

      Response response = await sl<DioClient>().get(ApiUrls.home);
      HomeDataEntity homeDataEntity = HomeDataModel.fromJson(response.data).toEntity();
      return Right(homeDataEntity);

    } catch (error, stackTrace) {
      log(
          "Home Remote DataSource: ",
          error: error,
          stackTrace: stackTrace
      );
      return Left(UnknownFailure(error.toString()));
    }
  }

}