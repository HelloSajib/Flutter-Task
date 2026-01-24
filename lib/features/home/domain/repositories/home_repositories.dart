import 'package:dartz/dartz.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/home/domain/entities/home_data_entity.dart';

abstract class HomeRepositories {
  Future<Either<Failure, HomeDataEntity>> getHomeData();
}