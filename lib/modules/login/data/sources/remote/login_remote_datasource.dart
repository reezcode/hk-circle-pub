import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:hk_circle/config/endpoint.dart';
import 'package:hk_circle/core/network/rs_api.dart';
import 'package:hk_circle/modules/login/data/entity/login_response.dart';
import 'package:package_info_plus/package_info_plus.dart';

@DataSource()
class LoginDatasource with DiCore {
  Future<LoginResponse> authenticate({
    required String username,
    required String password,
  }) async {
    final res = await get<RsAPI>().post(
        endpoint: Endpoint.login,
        fromJson: (json) => LoginResponse.fromJson(json),
        data: {
          "username": username,
          "password": password,
        });
    if (res.isSuccess) {
      FirebaseMessaging.instance.getToken().then((token) async {
        final deviceType = Platform.isAndroid ? "android" : "ios";
        final deviceName = Platform.localHostname;
        final deviceModel = deviceType == "android"
            ? (await DeviceInfoPlugin().androidInfo).model
            : (await DeviceInfoPlugin().iosInfo).name;

        final osVersion = Platform.operatingSystemVersion;
        final appVersion = (await PackageInfo.fromPlatform()).version;

        await get<RsAPI>().post(
          endpoint: Endpoint.saveDeviceToken,
          fromJson: (json) => json,
          data: {
            "device_token": token.toString(),
            "device_type": deviceType.toString(),
            "device_name": deviceName.toString(),
            "device_model": deviceModel.toString(),
            "os_version": osVersion.toString(),
            "app_version": appVersion.toString()
          },
        );
      });
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }
}
