import 'package:dartz/dartz.dart';
import 'package:fluttertask/core/error/failure.dart';
import 'package:fluttertask/features/product_details/domain/entities/product_details_entity.dart';

abstract class ProductDetailsRepositories {
  Future<Either<Failure, ProductDetailsEntity>> getProductDetails({required String slug});
}