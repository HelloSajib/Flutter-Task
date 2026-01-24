

import 'package:fluttertask/config/routes/router_transition.dart';
import 'package:fluttertask/features/home/presentation/pages/categories_page.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:fluttertask/features/products/presentation/pages/category_products_page.dart';
import 'package:fluttertask/features/products/presentation/pages/products_page.dart';
import 'package:go_router/go_router.dart';

class ProductsRouter {
  ProductsRouter._();

  static final List<GoRoute> routes = [

    /// Products Page Route
    GoRoute(
        path: ProductsPage.path,
        name: ProductsPage.name,
        pageBuilder: (context,state ){
          return CustomTransitionPage<void>(
              key: state.pageKey,
              child: ProductsPage(),
              transitionsBuilder: routerTransition
          );
        }
    ),

    /// Category Product Page Routes
    GoRoute(
        path: CategoryProductsPage.path,
        name: CategoryProductsPage.name,
        pageBuilder: (context,state ){
          return CustomTransitionPage<void>(
              key: state.pageKey,
              child: CategoryProductsPage(
                categoryId: state.uri.queryParameters["categoryId"] ?? "",
                categoryName: state.uri.queryParameters["categoryName"] ?? "",
              ),
              transitionsBuilder: routerTransition
          );
        }
    )


  ];

}