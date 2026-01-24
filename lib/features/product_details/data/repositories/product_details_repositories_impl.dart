import 'package:dartz/dartz.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/product_details/data/data_source/remote_datasource/product_details_remote_datasource.dart';
import 'package:fluttertask/features/product_details/domain/entities/product_details_entity.dart';
import 'package:fluttertask/features/product_details/domain/repositories/product_details_repositories.dart';

class ProductDetailsRepositoriesImpl implements ProductDetailsRepositories {

  @override
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails({required String slug}) async =>
      await sl<ProductDetailsRemoteDatasource>().getProductDetails(slug: slug);

}