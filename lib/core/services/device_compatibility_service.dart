import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DeviceCompatibilityService {
  static final DeviceCompatibilityService _instance =
      DeviceCompatibilityService._internal();
  factory DeviceCompatibilityService() => _instance;
  DeviceCompatibilityService._internal();

  bool? _isXiaomiDevice;
  bool? _hasScrollIssues;

  Future<bool> isXiaomiDevice() async {
    if (_isXiaomiDevice != null) return _isXiaomiDevice!;

    try {
      if (Platform.isAndroid) {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;

        final manufacturer = androidInfo.manufacturer.toLowerCase();
        final brand = androidInfo.brand.toLowerCase();

        _isXiaomiDevice = manufacturer.contains('xiaomi') ||
            brand.contains('xiaomi') ||
            brand.contains('redmi') ||
            brand.contains('realme') ||
            brand.contains('poco');

        return _isXiaomiDevice!;
      } else {
        _isXiaomiDevice = false;
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error checking if device is Xiaomi: $e');
      }
      _isXiaomiDevice = false;
      return false;
    }
  }

  Future<bool> hasScrollIssues() async {
    if (_hasScrollIssues != null) return _hasScrollIssues!;

    try {
      final isXiaomi = await isXiaomiDevice();

      if (isXiaomi && Platform.isAndroid) {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;

        final sdkInt = androidInfo.version.sdkInt;
        final model = androidInfo.model.toLowerCase();

        _hasScrollIssues = sdkInt >= 30 && isXiaomi ||
            model.contains('redmi note') ||
            model.contains('poco') ||
            model.contains('mi ');

        return _hasScrollIssues!;
      } else {
        _hasScrollIssues = false;
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error checking scroll issues: $e');
      }
      _hasScrollIssues = true;
      return true;
    }
  }

  Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      final isXiaomi = await isXiaomiDevice();
      final hasIssues = await hasScrollIssues();

      if (Platform.isAndroid) {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;

        return {
          'isXiaomiDevice': isXiaomi,
          'hasScrollIssues': hasIssues,
          'manufacturer': androidInfo.manufacturer,
          'brand': androidInfo.brand,
          'model': androidInfo.model,
          'androidVersion': androidInfo.version.release,
          'sdkInt': androidInfo.version.sdkInt,
          'isPhysicalDevice': androidInfo.isPhysicalDevice,
        };
      } else if (Platform.isIOS) {
        final deviceInfo = DeviceInfoPlugin();
        final iosInfo = await deviceInfo.iosInfo;

        return {
          'isXiaomiDevice': false,
          'hasScrollIssues': false,
          'model': iosInfo.model,
          'systemVersion': iosInfo.systemVersion,
          'isPhysicalDevice': iosInfo.isPhysicalDevice,
        };
      } else {
        return {
          'isXiaomiDevice': false,
          'hasScrollIssues': false,
          'platform': Platform.operatingSystem,
        };
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error retrieving device info: $e');
      }
      return {
        'error': e.toString(),
        'isXiaomiDevice': false,
        'hasScrollIssues': true,
      };
    }
  }

  bool shouldUseAlternativeLayout(BuildContext context) {
    try {
      final mediaQuery = MediaQuery.of(context);
      final screenHeight = mediaQuery.size.height;
      final screenWidth = mediaQuery.size.width;
      final devicePixelRatio = mediaQuery.devicePixelRatio;
      final aspectRatio = screenHeight / screenWidth;

      return aspectRatio > 2.2 ||
          devicePixelRatio > 3.5 ||
          screenWidth < 360 ||
          (_hasScrollIssues == true);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error determining layout: $e');
      }
      return true;
    }
  }

  Future<void> logDeviceInfo() async {
    if (kDebugMode) {
      final info = await getDeviceInfo();
      debugPrint('=== Device Compatibility Info ===');
      info.forEach((key, value) {
        debugPrint('$key: $value');
      });
      debugPrint('================================');
    }
  }
}

extension DeviceCompatibilityExtension on BuildContext {
  bool get shouldUseAlternativeLayout =>
      DeviceCompatibilityService().shouldUseAlternativeLayout(this);
}
