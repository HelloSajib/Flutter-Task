
import 'package:fluttertask/core/network/dio_client.dart';
import 'package:fluttertask/features/products/data/data_source/remote_datasouce/products_remote_datasource.dart';
import 'package:fluttertask/features/products/data/repositories/products_repositories_impl.dart';
import 'package:fluttertask/features/products/domain/repositories/products_repositories.dart';
import 'package:fluttertask/features/products/domain/usecases/get_products_usecase.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void initServiceLocator(){

  sl.registerSingleton<DioClient>(DioClient());

  /// Remote DataSource
  sl.registerLazySingleton<ProductsRemoteDatasource>(()=> ProductsRemoteDatasourceImpl());

  /// Repositories
  sl.registerLazySingleton<ProductsRepositories>(()=> ProductsRepositoriesImpl());

  /// UseCases
  /// Products UseCases
  sl.registerLazySingleton<GetProductsUseCase>(()=> GetProductsUseCase());

}