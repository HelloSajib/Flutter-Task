
import 'package:fluttertask/core/network/dio_client.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void initServiceLocator(){

  sl.registerSingleton<DioClient>(DioClient());

  /// Remote DataSource
  // sl.registerLazySingleton<HomeRemoteDatasource>(()=> ProductsRemoteDatasourceImpl());
  //
  // /// Repositories
  // sl.registerLazySingleton<ProductsRepositories>(()=> ProductsRepositoryIml());
  //
  // /// UseCases
  // /// Shop UseCases
  // sl.registerLazySingleton<GetProductsUseCase>(()=> GetProductsUseCase());
  // sl.registerLazySingleton<SearchProductsUseCase>(()=> SearchProductsUseCase());

}