import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static final storage = FlutterSecureStorage();

  Future<void> write(String key, String value) async {
    await storage.write(key: key, value: value);
  }

  Future<String?> read(String key) async {
    return await storage.read(key: key);
  }

  Future<void> delete(String key) async {
    await storage.delete(key: key);
  }

  Future<void> deleteAll() async {
    await storage.deleteAll();
  }

  Future<Map<String, String>> readAll() async {
    return await storage.readAll();
  }

  Future<bool> containsKey(String key) async {
    return await storage.containsKey(key: key);
  }

  Future<void> writeAll(Map<String, String> values) async {
    for (var entry in values.entries) {
      await storage.write(key: entry.key, value: entry.value);
    }
  }

  Future<void> writeIfAbsent(String key, String value) async {
    bool exists = await containsKey(key);
    if (!exists) {
      await write(key, value);
    }
  }

  Future<void> deleteIfExists(String key) async {
    bool exists = await containsKey(key);
    if (exists) {
      await delete(key);
    }
  }

  Future<void> clearExcept(List<String> keysToKeep) async {
    Map<String, String> allValues = await readAll();
    for (var key in allValues.keys) {
      if (!keysToKeep.contains(key)) {
        await delete(key);
      }
    }
  }

  Future<void> update(String key, String newValue) async {
    bool exists = await containsKey(key);
    if (exists) {
      await write(key, newValue);
    } else {
      throw Exception("Key '$key' does not exist.");
    }
  }
}
