import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_toolkit/utils/custom_logger.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_bor_task/core/di/injector.dart';

enum StorageKey {
  accessToken('access_token'),
  refreshToken('refresh_token'),
  anonymAccessToken('anonym_access_token'),
  anonymRefreshToken('anonym_refresh_token');

  static StorageKey? tryFromString(String name) {
    return StorageKey.values.firstWhereOrNull(
      (element) {
        return element.name == name;
      },
    );
  }

  static StorageKey fromString(String name) {
    return tryFromString(name)!;
  }

  const StorageKey(this.name);
  final String name;
}

@singleton
final class StorageService {
  StorageService(this.storage);

  final SharedPreferences storage;

  Future<void> setValue(StorageKey key, String value) async {
    await storage.setString(key.name, value);
  }

  String? getValue(StorageKey key) {
    return storage.getString(key.name);
  }

  /// Removes a stored value. Use for logout: remove only [StorageKey.accessToken]
  /// and [StorageKey.refreshToken]; do not remove anonym tokens.
  Future<void> removeValue(StorageKey key) async {
    await storage.remove(key.name);
  }
}
