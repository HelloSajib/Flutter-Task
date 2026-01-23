

import 'package:fluttertask/config/routes/router_transition.dart';
import 'package:fluttertask/features/home/presentation/pages/categories_page.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

class HomeRouter {
  HomeRouter._();

  static final List<GoRoute> routes = [

    /// Home Page Route
    GoRoute(
        path: HomePage.path,
        name: HomePage.name,
        pageBuilder: (context,state ){
          return CustomTransitionPage<void>(
              key: state.pageKey,
              child: HomePage(),
              transitionsBuilder: routerTransition
          );
        },
        routes: [

          /// Categories Page
          GoRoute(
            path: CategoriesPage.path,
            name: CategoriesPage.name,
            pageBuilder: (context,state ){
              return CustomTransitionPage<void>(
                  key: state.pageKey,
                  child: CategoriesPage(),
                  transitionsBuilder: routerTransition
              );
            },
          ),


        ]
    ),





  ];

}