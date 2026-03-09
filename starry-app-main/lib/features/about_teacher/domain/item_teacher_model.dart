import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_teacher_model.g.dart';
part 'item_teacher_model.freezed.dart';


@freezed
abstract class ItemTeacherModel with  _$ItemTeacherModel{
  const factory ItemTeacherModel({
    required String firstName,
    required String lastName,  
    required String birthDate,
    required String country,
    required bool termsAccepted,
  }) = _ItemTeacherModel;

  factory ItemTeacherModel.fromJson(Map<String, dynamic> json) => _$ItemTeacherModelFromJson(json);
  
}
