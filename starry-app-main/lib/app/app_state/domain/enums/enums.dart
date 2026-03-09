
import 'package:hive_ce/hive.dart';

part 'enums.g.dart';

enum OperationStatus { initial, loading, success, failure }

enum Gender {
  male,
  female;

  static Gender fromString(String value) {
    return Gender.values.firstWhere(
      (element) => element.name.toLowerCase() == value.toLowerCase(),
    );
  }
}

enum CourseLevel { beginner, intermediate, advanced }

@HiveType(typeId: 1)
enum UserType {
  @HiveField(0)
  student,

  @HiveField(1)
  teacher;

  /// Returns UserType if valid, or null if the code is unknown
  static UserType? fromCode(String code) {
    return switch (code) {
      'S' => UserType.student,
      'T' => UserType.teacher,
      _ => null, // This identifies an "Invalid" or "Unauthorized" user
    };
  }
}
