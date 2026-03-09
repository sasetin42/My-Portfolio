import 'package:hive_ce_flutter/adapters.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';

class HiveConfig {
  static const String userBoxName = 'user-data-box';
  static const String userBoxKey = 'user-data-box-key';

  static Future<void> init() async {
    await Hive.initFlutter();

    _registerAdapter();
    await _openBoxes();
  }

  static void _registerAdapter() {
    if (!Hive.isAdapterRegistered(0)) {
    
      Hive.registerAdapter(UserTypeAdapter());
    }
  }

  static Future<void> _openBoxes() async {
    await Hive.openBox<String>(userBoxName);
  }

  static Future<void> clearAllData() async {
    await Hive.box<String>(userBoxName).clear();
  }

  static Box<String> get userBox => Hive.box<String>(userBoxName);
}
