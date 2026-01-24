import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/usecase/usecase.dart';
import 'package:fluttertask/features/home/domain/entities/home_data_entity.dart';
import 'package:fluttertask/features/home/domain/repositories/home_repositories.dart';

class GetHomeDataUseCase extends UseCase<HomeDataEntity, dynamic>{

  @override
  Future<Either<Failure, HomeDataEntity>> call({params}) async =>
      await sl<HomeRepositories>().getHomeData();

}