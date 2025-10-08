import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';

import 'app_router.dart';

@Service()
class RouterService {
  late final AppRouter _appRouter;

  RouterService() {
    _appRouter = AppRouter();
  }

  AppRouter get router => _appRouter;

  RouterConfig<Object> get config => _appRouter.config();

  BuildContext? get context => _appRouter.navigatorKey.currentContext;

  BuildContext? get safeContext {
    final ctx = _appRouter.navigatorKey.currentContext;
    if (ctx != null && ctx.mounted) {
      return ctx;
    }
    return null;
  }

  Future<T?> push<T extends Object?>(PageRouteInfo route) {
    return _appRouter.push<T>(route);
  }

  void pop<T extends Object?>([T? result]) {
    _appRouter.maybePop<T>(result);
  }

  Future<T?> replace<T extends Object?>(PageRouteInfo route) {
    return _appRouter.replace<T>(route);
  }

  Future<void> replaceAll<T extends Object?>(List<PageRouteInfo> routes) {
    return _appRouter.replaceAll(routes);
  }

  Future<void> navigate(PageRouteInfo route) {
    return _appRouter.navigate(route);
  }

  void showSnackBar(String message, {Duration? duration}) {
    final ctx = safeContext;
    if (ctx != null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: duration ?? const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<T?> showAppDialog<T>({
    required Widget child,
    bool barrierDismissible = true,
  }) {
    final ctx = safeContext;
    if (ctx != null) {
      return showDialog<T>(
        context: ctx,
        barrierDismissible: barrierDismissible,
        builder: (context) => child,
      );
    }
    return Future.value(null);
  }

  Future<T?> showAppBottomSheet<T>({
    required Widget child,
    bool isScrollControlled = false,
  }) {
    final ctx = safeContext;
    if (ctx != null) {
      return showModalBottomSheet<T>(
        context: ctx,
        isScrollControlled: isScrollControlled,
        builder: (context) => child,
      );
    }
    return Future.value(null);
  }

  ThemeData? get theme {
    final ctx = safeContext;
    return ctx != null ? Theme.of(ctx) : null;
  }

  MediaQueryData? get mediaQuery {
    final ctx = safeContext;
    return ctx != null ? MediaQuery.of(ctx) : null;
  }

  bool get isDarkMode {
    final themeData = theme;
    return themeData?.brightness == Brightness.dark;
  }
}
