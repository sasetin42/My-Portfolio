import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';

part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
abstract class LoginModel with _$LoginModel {
  const factory LoginModel({
    required String token, 
    required UserType userType
  }) = _LoginModel;

  factory LoginModel.fromJson(Map<String, dynamic> json) => _$LoginModelFromJson(json);
}