import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';

part 'user_storage.g.dart';
part 'user_storage.freezed.dart';

@freezed
abstract class UserStorageModel with _$UserStorageModel {
  const factory UserStorageModel({
    required User user,
    required DateTime lastUpdated,
  }) = _UserStorageModel;

  factory UserStorageModel.fromJson(Map<String, dynamic> json) =>
      _$UserStorageModelFromJson(json);
}
