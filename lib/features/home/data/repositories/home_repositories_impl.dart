import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/home/data/datasource/remote_datasource/home_remote_datasource.dart';
import 'package:fluttertask/features/home/domain/entities/home_data_entity.dart';
import 'package:fluttertask/features/home/domain/repositories/home_repositories.dart';

class HomeRepositoriesImpl implements HomeRepositories{

  @override
  Future<Either<Failure, HomeDataEntity>> getHomeData() async =>
      await sl<HomeRemoteDatasource>().getHomeData();

}