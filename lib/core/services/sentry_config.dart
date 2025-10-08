import 'package:flutter/foundation.dart';
import 'package:hk_circle/core/models/flavor_enum.dart';
import 'package:hk_circle/core/services/device_compatibility_service.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class SentryConfig {
  static Future<void> initialize({
    required String sentryDSN,
    required AppRunner appRunner,
  }) async {
    await SentryFlutter.init((options) async {
      options.dsn = sentryDSN;
      options.environment = Flavor.prod.name;
      options.release =
          "hk-circle@${(await PackageInfo.fromPlatform()).version}";
      options.tracesSampleRate = 1.0;
      options.profilesSampleRate = 1.0;
      options.attachScreenshot = true;
      options.attachViewHierarchy = true;
      options.captureFailedRequests = true;
      options.enableLogs = true;
      options.beforeSend = (event, hint) async {
        try {
          final deviceService = DeviceCompatibilityService();
          final deviceInfo = await deviceService.getDeviceInfo();
          event.tags = {
            ...?event.tags,
            'is_xiaomi_device': deviceInfo['isXiaomiDevice'].toString(),
            'has_scroll_issues': deviceInfo['hasScrollIssues'].toString(),
            'device_manufacturer':
                deviceInfo['manufacturer']?.toString() ?? 'unknown',
            'device_model': deviceInfo['model']?.toString() ?? 'unknown',
          };
        } catch (e) {
          if (kDebugMode) {
            debugPrint('Error adding device info to Sentry event: $e');
          }
        }
        return event;
      };
    }, appRunner: appRunner);
  }

  static Future<void> reportError({
    required Object error,
    required StackTrace stackTrace,
    String? context,
    Map<String, dynamic>? additionalData,
  }) async {
    if (kDebugMode) {
      return;
    }

    try {
      await Sentry.captureException(
        error,
        stackTrace: stackTrace,
        withScope: (scope) {
          if (context != null) {
            scope.setTag('error_context', context);
          }

          if (additionalData != null) {
            additionalData.forEach((key, value) {
              scope.setTag(key, value.toString());
            });
          }

          scope.addBreadcrumb(
            Breadcrumb(
              message: 'Error occurred in $context',
              level: SentryLevel.error,
              timestamp: DateTime.now(),
            ),
          );
        },
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to report error to Sentry: $e');
      }
    }
  }

  static void addBreadcrumb({
    required String message,
    String? category,
    SentryLevel level = SentryLevel.info,
    Map<String, dynamic>? data,
  }) {
    if (kDebugMode) return;

    Sentry.addBreadcrumb(
      Breadcrumb(
        message: message,
        category: category,
        level: level,
        timestamp: DateTime.now(),
        data: data,
      ),
    );
  }

  static void setUser({
    String? id,
    String? email,
    String? username,
    Map<String, dynamic>? data,
  }) {
    if (kDebugMode) return;

    Sentry.configureScope((scope) {
      scope.setUser(
        SentryUser(id: id, email: email, username: username, data: data),
      );
    });
  }

  static void clearUser() {
    if (kDebugMode) return;

    Sentry.configureScope((scope) {
      scope.setUser(null);
    });
  }

  static void setTag(String key, String value) {
    if (kDebugMode) return;

    Sentry.configureScope((scope) {
      scope.setTag(key, value);
    });
  }

  static bool get isInitialized => !kDebugMode && Sentry.isEnabled;
}
