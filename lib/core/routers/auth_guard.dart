import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/routers/app_router.dart';

class AuthGuard extends AutoRouteGuard with DiCore, DiMixin {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final isAuth = await loginLocalDatasource.hasToken();
    if (!isAuth) {
      // router.push(const DashboardRoute());
      resolver.next(true);
    } else {
      router.push(DashboardRoute());
    }
  }
}
