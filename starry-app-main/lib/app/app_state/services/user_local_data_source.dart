import 'dart:convert';

import 'package:hive_ce/hive.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/app_state/domain/storage_models/user_storage.dart';
import 'package:starry_app/core/logger/logger.dart';

class UserLocalDataSource {
  final Box<String> _userBox;
  final String _userBoxKey;

  UserLocalDataSource({
    required String userBoxKey,
    required Box<String> userBox,
  }) : _userBox = userBox,
       _userBoxKey = userBoxKey;

  Future<void> saveUser({required User user}) async {
    final date = DateTime.now();
    final storageModel = UserStorageModel(user: user, lastUpdated: date);
    final rawJsonString = jsonEncode(storageModel.toJson());
    await _userBox.put(_userBoxKey, rawJsonString);
    appLogger.i('User Data saved to Local Storage $rawJsonString');
  }

  Future<User?> getUser() async {
    final String? rawJson = _userBox.get(_userBoxKey);
    if (rawJson == null) return null;
    try {
      final Map<String, dynamic> decode = jsonDecode(rawJson);
      final storageModel = UserStorageModel.fromJson(decode);

      return storageModel.user;
    } catch (e) {
      appLogger.w('Corrupted User Data, clearing: $e');
      await _userBox.delete(_userBoxKey);
      appLogger.w('deleted cache: $e');
      return null;
    }
  }

  Future<void> deleteUser() async {
    await _userBox.delete(_userBoxKey);
    appLogger.w('User Models are deleted!');
  }

}
