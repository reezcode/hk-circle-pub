import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/config/constant.dart';
import 'package:hk_circle/config/env_staging.dart';
import 'package:hk_circle/core/network/rs_api.dart';
import 'package:hk_circle/core/services/fcm.dart';
import 'package:hk_circle/design/components/error_boundary.dart';
import 'package:hk_circle/firebase_options.dart';
import 'package:hk_circle/gen/strings.dart';
import 'package:permission_handler/permission_handler.dart';

import 'design/components/custom_error_widget.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FCM.init();
  FCM.handleBackgroundNotification(message);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  GlobalErrorHandler.initialize();
  LocaleSettings.useDeviceLocale();
  await DiCore.initialize((con) {
    con.registerGeneratedDependencies();
    con.register(
      () => RsAPI(
        EnvStaging.baseUrl,
      ),
    );
  });

  ErrorWidget.builder = (FlutterErrorDetails details) {
    return CustomErrorWidget(errorMessage: details.exceptionAsString());
  };

  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> with DiCore, DiMixin {
  @override
  void initState() {
    _initFCM();
    super.initState();
  }

  void _initFCM() async {
    try {
      FCM.init();
      FCM.initToken();
      _requestPermissions();
      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
      await FirebaseMessaging.instance.setAutoInitEnabled(true);
    } catch (e) {
      debugPrint('Service initialization error: $e');
    }
  }

  void _requestPermissions() async {
    final notificationStatus = await Permission.notification.status;
    if (notificationStatus.isDenied) {
      await Permission.notification.request();
    }
    if (notificationStatus.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ErrorBoundary(
      child: TranslationProvider(
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'HK Circle',
          theme: Constant.appTheme,
          locale: LocaleSettings.currentLocale.flutterLocale,
          supportedLocales: AppLocaleUtils.supportedLocales,
          routeInformationParser: routerService.router.defaultRouteParser(),
          routerDelegate: AutoRouterDelegate(
            routerService.router,
            navigatorObservers: () => [AutoRouteObserver()],
          ),
        ),
      ),
    );
  }
}
