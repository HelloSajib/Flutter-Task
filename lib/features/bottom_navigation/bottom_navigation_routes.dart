import 'package:fluttertask/config/routes/router_transition.dart';
import 'package:fluttertask/features/bottom_navigation/presentation/pages/bottom_navigation_page.dart';
import 'package:fluttertask/features/home/home_routes.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationRouter {
  const BottomNavigationRouter._();

  static final List<ShellRoute> routes = [

    /// Bottom Navigation page routes
    ShellRoute(
        pageBuilder: (context, state, child){
          return CustomTransitionPage(
              key: state.pageKey,
              child: BottomNavigationPage(child: child),
              transitionsBuilder: routerTransition
          );
        },
        routes: [

          /// Shop Routes
          ...HomeRouter.routes,

        ]
    )

  ];

}