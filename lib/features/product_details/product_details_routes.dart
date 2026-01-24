

import 'package:fluttertask/config/routes/router_transition.dart';
import 'package:fluttertask/features/home/presentation/pages/categories_page.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:fluttertask/features/product_details/presentation/pages/product_details_page.dart';
import 'package:fluttertask/features/products/presentation/pages/products_page.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsRouter {
  ProductDetailsRouter._();

  static final List<GoRoute> routes = [

    /// Products Details Page Route
    GoRoute(
        path: ProductDetailsPage.path,
        name: ProductDetailsPage.name,
        pageBuilder: (context,state ){
          return CustomTransitionPage<void>(
              key: state.pageKey,
              child: ProductDetailsPage(
                slug: state.uri.queryParameters["slug"] ?? "",
              ),
              transitionsBuilder: routerTransition
          );
        }
    ),


  ];

}