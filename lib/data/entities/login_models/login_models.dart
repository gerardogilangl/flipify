import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'login_models.g.dart';
part 'login_models.freezed.dart';

@freezed
class LoginModels extends HiveObject with _$LoginModels {
  LoginModels._();

  @HiveType(typeId: 0)
  factory LoginModels({
    @HiveField(0) required String email,
    @JsonKey(name: 'first_name') @HiveField(1) required String firstName,
    @JsonKey(name: 'last_name') @HiveField(2) required String lastName,
    @JsonKey(name: 'is_verified') @HiveField(3) required bool isVerified,
    @HiveField(4) required String pid,
    @HiveField(5) required String token,
  }) = _LoginModels;

  factory LoginModels.fromJson(Map<String, dynamic> json) =>
      _$LoginModelsFromJson(json);
}
