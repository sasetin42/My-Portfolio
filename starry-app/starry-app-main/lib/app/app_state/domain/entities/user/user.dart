import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/ui/student/shell/main_layout.dart';
import 'package:starry_app/app/ui/teacher/shell/main_layout_teacher.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User.teacher({
    required String email,
    required String userId,
    required UserType userType,
    required String firstName,
    required String lastName,
    required DateTime birthDate,
    required Gender gender,
    required String country,

    required bool termsAccepted,
    DateTime? termsAcceptedAt,
    String? avatarKey,
    DateTime? avatarUpdatedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? avatarBase64,
  }) = _Teacher;

  const factory User.student({
    required String email,
    required String userId,
    required UserType userType,
    required String firstName,
    required String lastName,
    required DateTime birthDate,
    required Gender gender,
    required String country,

    required bool termsAccepted,
    DateTime? termsAcceptedAt,
    String? avatarKey,
    DateTime? avatarUpdatedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? avatarBase64,
  }) = _Student;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

extension UserDisplay on User {
  static final _dateFull = DateFormat.yMMMMd();
  static final _dateTimeFull = DateFormat('yMMMMd • hh:mm a');

  String get fullName => map(
    teacher: (field) => "${field.firstName} ${field.lastName}",
    student: (field) => '${field.firstName} ${field.lastName}',
  );

  String? get birthDateFormatted => maybeMap(
    student: (value) => _dateFull.format(value.birthDate),
    orElse: () => null,
  );

  String get emailText =>
      map(teacher: (field) => field.email, student: (field) => field.email);

  String get userIdText =>
      map(teacher: (value) => value.userId, student: (value) => value.userId);

  String get genderText => map(
    teacher: (value) =>
        "${gender.name[0].toUpperCase()} ${gender.name.substring(1)}",
    student: (value) =>
        "${gender.name[0].toUpperCase()} ${gender.name.substring(1)}",
  );

  String get countryText =>
      map(teacher: (value) => "-", student: (value) => value.country);

  String get termsAcceptedText => map(
    teacher: (value) => '-',
    student: (value) => value.termsAccepted ? 'Accepted' : 'Not accepted',
  );

  String get termsAcceptedAtFormatted => map(
    teacher: (value) => '-',
    student: (value) {
      final date = value.termsAcceptedAt;
      // If date is null, return a placeholder string
      return date != null ? _dateTimeFull.format(date) : 'N/A';
    },
  );

  String get createdAtFormatted => map(
    teacher: (value) => "-",
    student: (value) => _dateTimeFull.format(value.createdAt),
  );

  String get updatedAtFormatted => map(
    teacher: (value) => "-",
    student: (value) => _dateTimeFull.format(value.updatedAt),
  );

  String get avatarKeyText =>
      map(teacher: (value) => '-', student: (value) => value.avatarKey ?? '-');

  String get avatarUpdatedAtFormatted => map(
    teacher: (value) => "-",
    student: (value) => value.avatarUpdatedAt != null
        ? _dateTimeFull.format(value.avatarUpdatedAt!)
        : '-',
  );

  bool get hasAvatar => map(
    teacher: (value) => false,
    student: (value) => value.avatarKey != null && value.avatarKey!.isNotEmpty,
  );

  bool get hasAvatarBase64 => map(
    teacher: (value) => false,
    student: (value) =>
        value.avatarBase64 != null && value.avatarBase64!.isNotEmpty,
  );

  GlobalKey<ScaffoldState> get appBarScaffoldKey => map(
    teacher: (value) => teacherScaffoldKey,
    student: (value) => scaffoldKey,
  );

  Uint8List? get avatarBytes => map(
    teacher: (value) => null,
    student: (value) {
      if (value.avatarBase64 == null ||
          value.avatarBase64!.isEmpty ||
          value.avatarBase64!.contains('...')) {
        return null;
      }
      try {
        return base64Decode(value.avatarBase64!);
      } catch (_) {
        return null;
      }
    },
  );
}
