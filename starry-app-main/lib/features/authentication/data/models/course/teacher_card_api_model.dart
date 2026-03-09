// import 'package:freezed_annotation/freezed_annotation.dart';


// part 'teacher_card_api_model.freezed.dart';
// part 'teacher_card_api_model.g.dart';

// @freezed
// class TeacherCardApiModel{
//   final int id;
//   final String fullName;
//   final String avatarUrl;

//   TeacherCardApiModel({
//     required this.id,
//     required this.fullName,
//     required this.avatarUrl,
//   });


//   // factory TeacherCardApiModel.fromJson(Map<String, dynamic> json) {
//   //   return TeacherCardApiModel(
//   //     id: json['id'],
//   //     fullName: json['full_name'],
//   //     avatarUrl: json['avatar_url'],
//   //   );
//   // }

//   // Map<String, dynamic> toJson() {
//   //   return {'id': id, 'full_name': fullName, 'avatar_url': avatarUrl};
//   // }

  
//   factory TeacherCardApiModel.from
//   // factory TeacherCardApiModel.fromJson(Map<String, dynamic> json) => 
// }

import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_card_api_model.freezed.dart';
part 'teacher_card_api_model.g.dart';


@Freezed()
abstract class TeacherCardApiModel with _$TeacherCardApiModel {
  const factory TeacherCardApiModel({
    required int id,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'avatar_url') required String avatarUrl,
  }) = _TeacherCardApiModel;


  factory TeacherCardApiModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherCardApiModelFromJson(json);
}