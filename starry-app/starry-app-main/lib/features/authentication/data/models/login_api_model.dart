import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_api_model.freezed.dart';
part 'login_api_model.g.dart';

@freezed
abstract class LoginApiModel with _$LoginApiModel {
  const factory LoginApiModel({required String token, required String userType}) = _LoginApiModel;

  factory LoginApiModel.fromJson(Map<String, dynamic> json) =>
      _$LoginApiModelFromJson(json);
}
