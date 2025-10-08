import 'dart:developer';
import 'dart:io';

import 'package:dire_di_flutter/dire_di.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/modules/dashboard/data/entity/notification_item_entity.dart';
import 'package:hk_circle/modules/dashboard/domain/models/notification_model.dart';
import 'package:hk_circle/modules/login/data/sources/local/login_local_datasource.dart';

class FCM with DiCore, DiMixin {
  static late FlutterLocalNotificationsPlugin fltNotification;
  static final FCM _instance = FCM._internal();

  FCM._internal();

  factory FCM() => _instance;

  static void init() {
    var androidInit =
        const AndroidInitializationSettings('@drawable/ic_launcher');
    var iosInit = const DarwinInitializationSettings();
    var initSetting =
        InitializationSettings(android: androidInit, iOS: iosInit);

    fltNotification = FlutterLocalNotificationsPlugin();
    fltNotification.initialize(initSetting, onDidReceiveNotificationResponse:
        (NotificationResponse response) async {
      _handleNotificationTap(response.payload);
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        var androidDetails = AndroidNotificationDetails(
          'hk',
          'circle',
          channelDescription: 'hk_circle',
          importance: Importance.max,
          playSound: true,
          priority: Priority.high,
          enableVibration: true,
          icon: '@drawable/ic_launcher',
          // sound: channelId == 'qhsse-danger'
          //     ? const RawResourceAndroidNotificationSound('danger')
          //     : null,
          channelShowBadge: true,
          ticker: 'ticker',
        );
        var iosDetails = const DarwinNotificationDetails();
        var generalNotificationDetails =
            NotificationDetails(android: androidDetails, iOS: iosDetails);

        String body = notification.body!;

        fltNotification.show(
          notification.hashCode,
          notification.title,
          body,
          generalNotificationDetails,
          payload: _getPayloadFromMessage(message),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationTap(_getPayloadFromMessage(message));
    });

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        _handleNotificationTap(_getPayloadFromMessage(message));
      }
    });
  }

  static Future<void> handleBackgroundNotification(
      RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    if (notification != null && android != null) {
      var androidDetails = AndroidNotificationDetails(
        'hk',
        'circle2',
        channelDescription: 'hk_circle_2',
        importance: Importance.max,
        playSound: true,
        icon: '@drawable/ic_launcher',
        priority: Priority.high,
        // sound: channelId == 'qhsse-danger'
        //     ? const RawResourceAndroidNotificationSound('danger')
        //     : null,
        enableVibration: true,
        channelShowBadge: true,
        ticker: 'ticker',
      );
      var iosDetails = const DarwinNotificationDetails();
      var generalNotificationDetails =
          NotificationDetails(android: androidDetails, iOS: iosDetails);

      String body = notification.body!;

      fltNotification.show(
        notification.hashCode,
        notification.title,
        body,
        generalNotificationDetails,
        payload: _getPayloadFromMessage(message),
      );
    }
  }

  static void _handleNotificationTap(String? payload) {
    if (payload != null) {
      try {
        Map<String, dynamic> item =
            Map<String, dynamic>.from(Uri.splitQueryString(payload));
        log('FCM Notification payload: $item');

        final moduleName = item['module_name']?.toString();
        final id = item['id']?.toString();

        if (moduleName != null && id != null) {
          // Create a temporary NotificationItemEntity to use the existing parsing logic
          final entity = NotificationItemEntity(
            moduleName: moduleName,
            id: int.tryParse(id) ?? 0,
            noBap: item['no_bap']?.toString() ?? '',
            namaProyek: item['nama_proyek']?.toString(),
            updatedAt: DateTime.now().toIso8601String(),
          );

          // Convert to NotificationModel to get proper navigation logic
          final notificationModel = NotificationModel.fromEntity(entity);

          // Navigate using the same logic as the notification list
          FCM()._navigateToNotificationDetail(notificationModel);
        } else {
          log('FCM: Missing required fields (module_name or id) in notification payload');
        }
      } catch (e) {
        log('FCM: Error handling notification tap: $e');
      }
    }
  }

  void _navigateToNotificationDetail(NotificationModel model) {
    try {
      if (model.isPostInvoice) {
        // Navigate to post invoice detail
        routerService.push(InvoiceDetailRoute(
          projectId: model.id.toString(),
          invType: '',
          docType: 'post',
        ));
      } else {
        // Navigate to park invoice detail with specific invoice type
        final invoiceType = model.invoiceType?.value ?? 'bujk';
        routerService.push(InvoiceDetailRoute(
          projectId: model.id.toString(),
          invType: invoiceType,
          docType: 'park',
        ));
      }
      log('FCM: Successfully navigated to ${model.documentType.value} invoice detail (ID: ${model.id}, Type: ${model.invoiceType?.value ?? 'N/A'})');
    } catch (e) {
      log('FCM: Error navigating to notification detail: $e');
    }
  }

  static String _getPayloadFromMessage(RemoteMessage message) {
    return Uri(queryParameters: message.data).query;
  }

  static void initToken() async {
    if (Platform.isIOS) {
      await FirebaseMessaging.instance.getAPNSToken().then((value) async {
        if (value != null) {
          await LoginLocalDatasource().saveFCMToken(value);
        }
      });
    } else {
      await FirebaseMessaging.instance.getToken().then((value) async {
        if (value != null) {
          await LoginLocalDatasource().saveFCMToken(value);
        }
      });
    }
  }
}
