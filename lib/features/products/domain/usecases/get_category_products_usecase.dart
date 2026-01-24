import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/core/usecase/usecase.dart';
import 'package:fluttertask/features/products/domain/entities/category_products_entity.dart';
import 'package:fluttertask/features/products/domain/repositories/products_repositories.dart';

class GetCategoryProductsUseCase extends UseCase<CategoryProductsEntity, String>{

  @override
  Future<Either<Failure, CategoryProductsEntity>> call({String? params}) async =>
      await sl<ProductsRepositories>().getCategoryProducts(params ?? "");

}