import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/usecase/usecase.dart';
import 'package:fluttertask/features/product_details/domain/entities/product_details_entity.dart';
import 'package:fluttertask/features/product_details/domain/repositories/product_details_repositories.dart';

class GetProductDetailsUseCase extends UseCase<ProductDetailsEntity, String>{

  @override
  Future<Either<Failure, ProductDetailsEntity>> call({String? params}) async =>
      await sl<ProductDetailsRepositories>().getProductDetails(slug: params ?? "");


}