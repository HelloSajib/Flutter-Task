
import 'package:fluttertask/core/network/dio_client.dart';
import 'package:fluttertask/features/product_details/data/data_source/remote_datasource/product_details_remote_datasource.dart';
import 'package:fluttertask/features/product_details/data/repositories/product_details_repositories_impl.dart';
import 'package:fluttertask/features/product_details/domain/usecases/get_product_details_usecase.dart';
import 'package:fluttertask/features/products/data/data_source/remote_datasouce/products_remote_datasource.dart';
import 'package:fluttertask/features/products/data/repositories/products_repositories_impl.dart';
import 'package:fluttertask/features/products/domain/repositories/products_repositories.dart';
import 'package:fluttertask/features/products/domain/usecases/get_products_usecase.dart';
import 'package:get_it/get_it.dart';

import '../../features/product_details/domain/repositories/product_details_repositories.dart';

final sl = GetIt.instance;

void initServiceLocator(){

  sl.registerSingleton<DioClient>(DioClient());

  /// Remote DataSource
  sl.registerLazySingleton<ProductsRemoteDatasource>(()=> ProductsRemoteDatasourceImpl());
  sl.registerLazySingleton<ProductDetailsRemoteDatasource>(()=> ProductDetailsRemoteDatasourceImpl());

  /// Repositories
  sl.registerLazySingleton<ProductsRepositories>(()=> ProductsRepositoriesImpl());
  sl.registerLazySingleton<ProductDetailsRepositories>(()=> ProductDetailsRepositoriesImpl());


  /// UseCases
  /// Products UseCases
  sl.registerLazySingleton<GetProductsUseCase>(()=> GetProductsUseCase());

  /// Products Details UseCases
  sl.registerLazySingleton<GetProductDetailsUseCase>(()=> GetProductDetailsUseCase());

}