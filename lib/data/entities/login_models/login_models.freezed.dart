// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginModels _$LoginModelsFromJson(Map<String, dynamic> json) {
  return _LoginModels.fromJson(json);
}

/// @nodoc
mixin _$LoginModels {
  @HiveField(0)
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  @HiveField(1)
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  @HiveField(2)
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified')
  @HiveField(3)
  bool get isVerified => throw _privateConstructorUsedError;
  @HiveField(4)
  String get pid => throw _privateConstructorUsedError;
  @HiveField(5)
  String get token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginModelsCopyWith<LoginModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginModelsCopyWith<$Res> {
  factory $LoginModelsCopyWith(
          LoginModels value, $Res Function(LoginModels) then) =
      _$LoginModelsCopyWithImpl<$Res, LoginModels>;
  @useResult
  $Res call(
      {@HiveField(0) String email,
      @JsonKey(name: 'first_name') @HiveField(1) String firstName,
      @JsonKey(name: 'last_name') @HiveField(2) String lastName,
      @JsonKey(name: 'is_verified') @HiveField(3) bool isVerified,
      @HiveField(4) String pid,
      @HiveField(5) String token});
}

/// @nodoc
class _$LoginModelsCopyWithImpl<$Res, $Val extends LoginModels>
    implements $LoginModelsCopyWith<$Res> {
  _$LoginModelsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? isVerified = null,
    Object? pid = null,
    Object? token = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      pid: null == pid
          ? _value.pid
          : pid // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginModelsImplCopyWith<$Res>
    implements $LoginModelsCopyWith<$Res> {
  factory _$$LoginModelsImplCopyWith(
          _$LoginModelsImpl value, $Res Function(_$LoginModelsImpl) then) =
      __$$LoginModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String email,
      @JsonKey(name: 'first_name') @HiveField(1) String firstName,
      @JsonKey(name: 'last_name') @HiveField(2) String lastName,
      @JsonKey(name: 'is_verified') @HiveField(3) bool isVerified,
      @HiveField(4) String pid,
      @HiveField(5) String token});
}

/// @nodoc
class __$$LoginModelsImplCopyWithImpl<$Res>
    extends _$LoginModelsCopyWithImpl<$Res, _$LoginModelsImpl>
    implements _$$LoginModelsImplCopyWith<$Res> {
  __$$LoginModelsImplCopyWithImpl(
      _$LoginModelsImpl _value, $Res Function(_$LoginModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? isVerified = null,
    Object? pid = null,
    Object? token = null,
  }) {
    return _then(_$LoginModelsImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      pid: null == pid
          ? _value.pid
          : pid // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 0)
class _$LoginModelsImpl extends _LoginModels {
  _$LoginModelsImpl(
      {@HiveField(0) required this.email,
      @JsonKey(name: 'first_name') @HiveField(1) required this.firstName,
      @JsonKey(name: 'last_name') @HiveField(2) required this.lastName,
      @JsonKey(name: 'is_verified') @HiveField(3) required this.isVerified,
      @HiveField(4) required this.pid,
      @HiveField(5) required this.token})
      : super._();

  factory _$LoginModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginModelsImplFromJson(json);

  @override
  @HiveField(0)
  final String email;
  @override
  @JsonKey(name: 'first_name')
  @HiveField(1)
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  @HiveField(2)
  final String lastName;
  @override
  @JsonKey(name: 'is_verified')
  @HiveField(3)
  final bool isVerified;
  @override
  @HiveField(4)
  final String pid;
  @override
  @HiveField(5)
  final String token;

  @override
  String toString() {
    return 'LoginModels(email: $email, firstName: $firstName, lastName: $lastName, isVerified: $isVerified, pid: $pid, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginModelsImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.pid, pid) || other.pid == pid) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, email, firstName, lastName, isVerified, pid, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginModelsImplCopyWith<_$LoginModelsImpl> get copyWith =>
      __$$LoginModelsImplCopyWithImpl<_$LoginModelsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginModelsImplToJson(
      this,
    );
  }
}

abstract class _LoginModels extends LoginModels {
  factory _LoginModels(
      {@HiveField(0) required final String email,
      @JsonKey(name: 'first_name')
      @HiveField(1)
      required final String firstName,
      @JsonKey(name: 'last_name') @HiveField(2) required final String lastName,
      @JsonKey(name: 'is_verified')
      @HiveField(3)
      required final bool isVerified,
      @HiveField(4) required final String pid,
      @HiveField(5) required final String token}) = _$LoginModelsImpl;
  _LoginModels._() : super._();

  factory _LoginModels.fromJson(Map<String, dynamic> json) =
      _$LoginModelsImpl.fromJson;

  @override
  @HiveField(0)
  String get email;
  @override
  @JsonKey(name: 'first_name')
  @HiveField(1)
  String get firstName;
  @override
  @JsonKey(name: 'last_name')
  @HiveField(2)
  String get lastName;
  @override
  @JsonKey(name: 'is_verified')
  @HiveField(3)
  bool get isVerified;
  @override
  @HiveField(4)
  String get pid;
  @override
  @HiveField(5)
  String get token;
  @override
  @JsonKey(ignore: true)
  _$$LoginModelsImplCopyWith<_$LoginModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
