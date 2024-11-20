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
  bool get status => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  String get token => throw _privateConstructorUsedError;
  @HiveField(3)
  LoginUserData get user => throw _privateConstructorUsedError;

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
      {@HiveField(0) bool status,
      @HiveField(1) String message,
      @HiveField(2) String token,
      @HiveField(3) LoginUserData user});

  $LoginUserDataCopyWith<$Res> get user;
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
    Object? status = null,
    Object? message = null,
    Object? token = null,
    Object? user = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as LoginUserData,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LoginUserDataCopyWith<$Res> get user {
    return $LoginUserDataCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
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
      {@HiveField(0) bool status,
      @HiveField(1) String message,
      @HiveField(2) String token,
      @HiveField(3) LoginUserData user});

  @override
  $LoginUserDataCopyWith<$Res> get user;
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
    Object? status = null,
    Object? message = null,
    Object? token = null,
    Object? user = null,
  }) {
    return _then(_$LoginModelsImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as LoginUserData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 0)
class _$LoginModelsImpl extends _LoginModels {
  _$LoginModelsImpl(
      {@HiveField(0) required this.status,
      @HiveField(1) required this.message,
      @HiveField(2) required this.token,
      @HiveField(3) required this.user})
      : super._();

  factory _$LoginModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginModelsImplFromJson(json);

  @override
  @HiveField(0)
  final bool status;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final String token;
  @override
  @HiveField(3)
  final LoginUserData user;

  @override
  String toString() {
    return 'LoginModels(status: $status, message: $message, token: $token, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginModelsImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, token, user);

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
      {@HiveField(0) required final bool status,
      @HiveField(1) required final String message,
      @HiveField(2) required final String token,
      @HiveField(3) required final LoginUserData user}) = _$LoginModelsImpl;
  _LoginModels._() : super._();

  factory _LoginModels.fromJson(Map<String, dynamic> json) =
      _$LoginModelsImpl.fromJson;

  @override
  @HiveField(0)
  bool get status;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  String get token;
  @override
  @HiveField(3)
  LoginUserData get user;
  @override
  @JsonKey(ignore: true)
  _$$LoginModelsImplCopyWith<_$LoginModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoginUserData _$LoginUserDataFromJson(Map<String, dynamic> json) {
  return _LoginUserData.fromJson(json);
}

/// @nodoc
mixin _$LoginUserData {
  @JsonKey(name: 'first_name')
  @HiveField(0)
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  @HiveField(1)
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_verified')
  @HiveField(2)
  bool get isVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'username')
  @HiveField(3)
  String get username => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  @HiveField(4)
  String get email => throw _privateConstructorUsedError;
  @HiveField(5)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_picture')
  @HiveField(6)
  String get profilePicture => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginUserDataCopyWith<LoginUserData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginUserDataCopyWith<$Res> {
  factory $LoginUserDataCopyWith(
          LoginUserData value, $Res Function(LoginUserData) then) =
      _$LoginUserDataCopyWithImpl<$Res, LoginUserData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'first_name') @HiveField(0) String firstName,
      @JsonKey(name: 'last_name') @HiveField(1) String lastName,
      @JsonKey(name: 'is_verified') @HiveField(2) bool isVerified,
      @JsonKey(name: 'username') @HiveField(3) String username,
      @JsonKey(name: 'email') @HiveField(4) String email,
      @HiveField(5) String id,
      @JsonKey(name: 'profile_picture') @HiveField(6) String profilePicture});
}

/// @nodoc
class _$LoginUserDataCopyWithImpl<$Res, $Val extends LoginUserData>
    implements $LoginUserDataCopyWith<$Res> {
  _$LoginUserDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? isVerified = null,
    Object? username = null,
    Object? email = null,
    Object? id = null,
    Object? profilePicture = null,
  }) {
    return _then(_value.copyWith(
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
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      profilePicture: null == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginUserDataImplCopyWith<$Res>
    implements $LoginUserDataCopyWith<$Res> {
  factory _$$LoginUserDataImplCopyWith(
          _$LoginUserDataImpl value, $Res Function(_$LoginUserDataImpl) then) =
      __$$LoginUserDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'first_name') @HiveField(0) String firstName,
      @JsonKey(name: 'last_name') @HiveField(1) String lastName,
      @JsonKey(name: 'is_verified') @HiveField(2) bool isVerified,
      @JsonKey(name: 'username') @HiveField(3) String username,
      @JsonKey(name: 'email') @HiveField(4) String email,
      @HiveField(5) String id,
      @JsonKey(name: 'profile_picture') @HiveField(6) String profilePicture});
}

/// @nodoc
class __$$LoginUserDataImplCopyWithImpl<$Res>
    extends _$LoginUserDataCopyWithImpl<$Res, _$LoginUserDataImpl>
    implements _$$LoginUserDataImplCopyWith<$Res> {
  __$$LoginUserDataImplCopyWithImpl(
      _$LoginUserDataImpl _value, $Res Function(_$LoginUserDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = null,
    Object? lastName = null,
    Object? isVerified = null,
    Object? username = null,
    Object? email = null,
    Object? id = null,
    Object? profilePicture = null,
  }) {
    return _then(_$LoginUserDataImpl(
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
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      profilePicture: null == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 1)
class _$LoginUserDataImpl extends _LoginUserData {
  _$LoginUserDataImpl(
      {@JsonKey(name: 'first_name') @HiveField(0) required this.firstName,
      @JsonKey(name: 'last_name') @HiveField(1) required this.lastName,
      @JsonKey(name: 'is_verified') @HiveField(2) required this.isVerified,
      @JsonKey(name: 'username') @HiveField(3) required this.username,
      @JsonKey(name: 'email') @HiveField(4) required this.email,
      @HiveField(5) required this.id,
      @JsonKey(name: 'profile_picture')
      @HiveField(6)
      required this.profilePicture})
      : super._();

  factory _$LoginUserDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginUserDataImplFromJson(json);

  @override
  @JsonKey(name: 'first_name')
  @HiveField(0)
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  @HiveField(1)
  final String lastName;
  @override
  @JsonKey(name: 'is_verified')
  @HiveField(2)
  final bool isVerified;
  @override
  @JsonKey(name: 'username')
  @HiveField(3)
  final String username;
  @override
  @JsonKey(name: 'email')
  @HiveField(4)
  final String email;
  @override
  @HiveField(5)
  final String id;
  @override
  @JsonKey(name: 'profile_picture')
  @HiveField(6)
  final String profilePicture;

  @override
  String toString() {
    return 'LoginUserData(firstName: $firstName, lastName: $lastName, isVerified: $isVerified, username: $username, email: $email, id: $id, profilePicture: $profilePicture)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginUserDataImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, firstName, lastName, isVerified,
      username, email, id, profilePicture);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginUserDataImplCopyWith<_$LoginUserDataImpl> get copyWith =>
      __$$LoginUserDataImplCopyWithImpl<_$LoginUserDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginUserDataImplToJson(
      this,
    );
  }
}

abstract class _LoginUserData extends LoginUserData {
  factory _LoginUserData(
      {@JsonKey(name: 'first_name')
      @HiveField(0)
      required final String firstName,
      @JsonKey(name: 'last_name') @HiveField(1) required final String lastName,
      @JsonKey(name: 'is_verified')
      @HiveField(2)
      required final bool isVerified,
      @JsonKey(name: 'username') @HiveField(3) required final String username,
      @JsonKey(name: 'email') @HiveField(4) required final String email,
      @HiveField(5) required final String id,
      @JsonKey(name: 'profile_picture')
      @HiveField(6)
      required final String profilePicture}) = _$LoginUserDataImpl;
  _LoginUserData._() : super._();

  factory _LoginUserData.fromJson(Map<String, dynamic> json) =
      _$LoginUserDataImpl.fromJson;

  @override
  @JsonKey(name: 'first_name')
  @HiveField(0)
  String get firstName;
  @override
  @JsonKey(name: 'last_name')
  @HiveField(1)
  String get lastName;
  @override
  @JsonKey(name: 'is_verified')
  @HiveField(2)
  bool get isVerified;
  @override
  @JsonKey(name: 'username')
  @HiveField(3)
  String get username;
  @override
  @JsonKey(name: 'email')
  @HiveField(4)
  String get email;
  @override
  @HiveField(5)
  String get id;
  @override
  @JsonKey(name: 'profile_picture')
  @HiveField(6)
  String get profilePicture;
  @override
  @JsonKey(ignore: true)
  _$$LoginUserDataImplCopyWith<_$LoginUserDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
