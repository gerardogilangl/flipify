import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'login_models.g.dart';
part 'login_models.freezed.dart';

@freezed
class LoginModels extends HiveObject with _$LoginModels {
  LoginModels._();

  @HiveType(typeId: 0)
  factory LoginModels({
    @HiveField(0) required bool status,
    @HiveField(1) required String message,
    @HiveField(2) required String token,
    @HiveField(3) required LoginUserData user,
  }) = _LoginModels;

  factory LoginModels.fromJson(Map<String, dynamic> json) =>
      _$LoginModelsFromJson(json);
}

@freezed
class LoginUserData extends HiveObject with _$LoginUserData {
  LoginUserData._();

  @HiveType(typeId: 1)
  factory LoginUserData({
    @JsonKey(name: 'first_name') @HiveField(0) required String firstName,
    @JsonKey(name: 'last_name') @HiveField(1) required String lastName,
    @JsonKey(name: 'is_verified') @HiveField(2) required bool isVerified,
    @JsonKey(name: 'username') @HiveField(3) required String username,
    @JsonKey(name: 'email') @HiveField(4) required String email,
    @HiveField(5) required String id,
    @JsonKey(name: 'profile_picture')
    @HiveField(6)
    required String profilePicture,
  }) = _LoginUserData;

  factory LoginUserData.fromJson(Map<String, dynamic> json) =>
      _$LoginUserDataFromJson(json);
}
