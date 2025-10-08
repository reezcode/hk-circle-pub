import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/core/storage/storage_service.dart';

@DataSource()
class LoginLocalDatasource {
  Future<void> saveToken(String token) async {
    await StorageService().write('auth_token', token);
  }

  Future<String?> getToken() async {
    return await StorageService().read('auth_token');
  }

  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> clearToken() async {
    await StorageService().delete('auth_token');
  }

  Future<void> saveFCMToken(String token) async {
    await StorageService().write('fcm_token', token);
  }

  Future<String?> getFCMToken() async {
    return await StorageService().read('fcm_token');
  }

  Future<void> clearFCMToken() async {
    await StorageService().delete('fcm_token');
  }
}
