import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/usecase/usecase.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';
import 'package:fluttertask/features/products/domain/repositories/products_repositories.dart';

class GetProductsUseCase extends UseCase<ProductsEntity, dynamic>{

  @override
  Future<Either<Failure, ProductsEntity>> call({params}) async =>
      await sl<ProductsRepositories>().getProducts();

}