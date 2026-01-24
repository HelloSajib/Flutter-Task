
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertask/features/products/presentation/bloc/products_bloc.dart';

class AppBlocProviders {
  const AppBlocProviders._();

  /// All Bloc Providers are created here
  static List<BlocProvider> get providers => [
    BlocProvider<ProductsBloc>(create: (context)=> ProductsBloc()),
  ];

}
