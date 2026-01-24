import 'package:fluttertask/config/routes/route_error_page.dart';
import 'package:fluttertask/features/bottom_navigation/bottom_navigation_routes.dart';
import 'package:fluttertask/features/home/home_routes.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertask/features/product_details/product_details_routes.dart';
import 'package:fluttertask/features/products/products_routes.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


class AppRouter {
  AppRouter._(); // Private constructor to prevent instantiation

  /// Create GoRouter instance
  static final GoRouter routes = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: HomePage.path, // Default route
    debugLogDiagnostics: true,
    errorBuilder: (context,state)=> ErrorPage(state: state),
    redirect: (BuildContext context, GoRouterState state){
      return null;
    },
    routes: [


      /// Home Routes
      ...BottomNavigationRouter.routes,

      /// Products Routes
      ...ProductsRouter.routes,

      /// Product Details Routes
      ...ProductDetailsRouter.routes,

    ]
  );
}
