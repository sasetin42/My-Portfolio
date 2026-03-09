
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';

part 'auth_session_model.freezed.dart';
part 'auth_session_model.g.dart';

@freezed
abstract class AuthSessionModel with _$AuthSessionModel{
  const factory AuthSessionModel({
    required String token, 
    required UserType userType
  }) = _AuthSessionModel;

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) => _$AuthSessionModelFromJson(json);
}