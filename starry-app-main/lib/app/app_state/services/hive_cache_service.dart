// import 'package:hive/hive.dart';
// import 'package:logging/logging.dart';

// class HiveCacheService<T> {
//   final String boxName;
  

//   HiveCacheService(this.boxName);

//   final appLogger = Logger('HiveCacheService');

//   Box<T> get box => Hive.box<T>(boxName); // just reference the already opened box

//   Future<void> save(String key, T value) async {
//     appLogger.info('Save data in cache: key $key');
//     appLogger.info('Save data in cache: $T');
//     await box.put(key, value);
//   }

//   T? get(String key) => box.get(key);

//   Future<void> delete(String key) async {
//     appLogger.info('Delete data in cache using: $key');
//     await box.delete(key);
//   }

//   List<T> getAll() => box.values.toList();

//   Future<void> clear() async {
//     appLogger.info('Clear data in cache');
//     await box.clear();
//   }
// }
