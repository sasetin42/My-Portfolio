import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_card.freezed.dart';

@freezed
abstract class TeacherCard with _$TeacherCard{
  const factory TeacherCard({
    required int id,
    required String fullName,
    required String avatarUrl,
  }) = _TeacherCard;
}