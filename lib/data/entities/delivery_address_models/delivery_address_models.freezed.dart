// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivery_address_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeliveryAddressModels _$DeliveryAddressModelsFromJson(
    Map<String, dynamic> json) {
  return _DeliveryAddressModels.fromJson(json);
}

/// @nodoc
mixin _$DeliveryAddressModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<DeliveryAddressData> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeliveryAddressModelsCopyWith<DeliveryAddressModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryAddressModelsCopyWith<$Res> {
  factory $DeliveryAddressModelsCopyWith(DeliveryAddressModels value,
          $Res Function(DeliveryAddressModels) then) =
      _$DeliveryAddressModelsCopyWithImpl<$Res, DeliveryAddressModels>;
  @useResult
  $Res call({bool status, String message, List<DeliveryAddressData> result});
}

/// @nodoc
class _$DeliveryAddressModelsCopyWithImpl<$Res,
        $Val extends DeliveryAddressModels>
    implements $DeliveryAddressModelsCopyWith<$Res> {
  _$DeliveryAddressModelsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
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
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as List<DeliveryAddressData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeliveryAddressModelsImplCopyWith<$Res>
    implements $DeliveryAddressModelsCopyWith<$Res> {
  factory _$$DeliveryAddressModelsImplCopyWith(
          _$DeliveryAddressModelsImpl value,
          $Res Function(_$DeliveryAddressModelsImpl) then) =
      __$$DeliveryAddressModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<DeliveryAddressData> result});
}

/// @nodoc
class __$$DeliveryAddressModelsImplCopyWithImpl<$Res>
    extends _$DeliveryAddressModelsCopyWithImpl<$Res,
        _$DeliveryAddressModelsImpl>
    implements _$$DeliveryAddressModelsImplCopyWith<$Res> {
  __$$DeliveryAddressModelsImplCopyWithImpl(_$DeliveryAddressModelsImpl _value,
      $Res Function(_$DeliveryAddressModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$DeliveryAddressModelsImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      result: null == result
          ? _value._result
          : result // ignore: cast_nullable_to_non_nullable
              as List<DeliveryAddressData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryAddressModelsImpl implements _DeliveryAddressModels {
  _$DeliveryAddressModelsImpl(
      {required this.status,
      required this.message,
      required final List<DeliveryAddressData> result})
      : _result = result;

  factory _$DeliveryAddressModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryAddressModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<DeliveryAddressData> _result;
  @override
  List<DeliveryAddressData> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'DeliveryAddressModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryAddressModelsImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._result, _result));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message,
      const DeepCollectionEquality().hash(_result));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryAddressModelsImplCopyWith<_$DeliveryAddressModelsImpl>
      get copyWith => __$$DeliveryAddressModelsImplCopyWithImpl<
          _$DeliveryAddressModelsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryAddressModelsImplToJson(
      this,
    );
  }
}

abstract class _DeliveryAddressModels implements DeliveryAddressModels {
  factory _DeliveryAddressModels(
          {required final bool status,
          required final String message,
          required final List<DeliveryAddressData> result}) =
      _$DeliveryAddressModelsImpl;

  factory _DeliveryAddressModels.fromJson(Map<String, dynamic> json) =
      _$DeliveryAddressModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<DeliveryAddressData> get result;
  @override
  @JsonKey(ignore: true)
  _$$DeliveryAddressModelsImplCopyWith<_$DeliveryAddressModelsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DeliveryAddressData _$DeliveryAddressDataFromJson(Map<String, dynamic> json) {
  return _DeliveryAddressData.fromJson(json);
}

/// @nodoc
mixin _$DeliveryAddressData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String? get postal_code => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  bool get is_primary => throw _privateConstructorUsedError;
  String? get latitude => throw _privateConstructorUsedError;
  String? get longitude => throw _privateConstructorUsedError;
  String? get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;
  String? get deleted_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeliveryAddressDataCopyWith<DeliveryAddressData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryAddressDataCopyWith<$Res> {
  factory $DeliveryAddressDataCopyWith(
          DeliveryAddressData value, $Res Function(DeliveryAddressData) then) =
      _$DeliveryAddressDataCopyWithImpl<$Res, DeliveryAddressData>;
  @useResult
  $Res call(
      {String id,
      String name,
      String phone,
      String email,
      String city,
      String? postal_code,
      String? address,
      String? notes,
      String user_id,
      bool is_primary,
      String? latitude,
      String? longitude,
      String? created_at,
      String? updated_at,
      String? deleted_at});
}

/// @nodoc
class _$DeliveryAddressDataCopyWithImpl<$Res, $Val extends DeliveryAddressData>
    implements $DeliveryAddressDataCopyWith<$Res> {
  _$DeliveryAddressDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? phone = null,
    Object? email = null,
    Object? city = null,
    Object? postal_code = freezed,
    Object? address = freezed,
    Object? notes = freezed,
    Object? user_id = null,
    Object? is_primary = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? created_at = freezed,
    Object? updated_at = freezed,
    Object? deleted_at = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      postal_code: freezed == postal_code
          ? _value.postal_code
          : postal_code // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      is_primary: null == is_primary
          ? _value.is_primary
          : is_primary // ignore: cast_nullable_to_non_nullable
              as bool,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
      created_at: freezed == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String?,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeliveryAddressDataImplCopyWith<$Res>
    implements $DeliveryAddressDataCopyWith<$Res> {
  factory _$$DeliveryAddressDataImplCopyWith(_$DeliveryAddressDataImpl value,
          $Res Function(_$DeliveryAddressDataImpl) then) =
      __$$DeliveryAddressDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String phone,
      String email,
      String city,
      String? postal_code,
      String? address,
      String? notes,
      String user_id,
      bool is_primary,
      String? latitude,
      String? longitude,
      String? created_at,
      String? updated_at,
      String? deleted_at});
}

/// @nodoc
class __$$DeliveryAddressDataImplCopyWithImpl<$Res>
    extends _$DeliveryAddressDataCopyWithImpl<$Res, _$DeliveryAddressDataImpl>
    implements _$$DeliveryAddressDataImplCopyWith<$Res> {
  __$$DeliveryAddressDataImplCopyWithImpl(_$DeliveryAddressDataImpl _value,
      $Res Function(_$DeliveryAddressDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? phone = null,
    Object? email = null,
    Object? city = null,
    Object? postal_code = freezed,
    Object? address = freezed,
    Object? notes = freezed,
    Object? user_id = null,
    Object? is_primary = null,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? created_at = freezed,
    Object? updated_at = freezed,
    Object? deleted_at = freezed,
  }) {
    return _then(_$DeliveryAddressDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      postal_code: freezed == postal_code
          ? _value.postal_code
          : postal_code // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      is_primary: null == is_primary
          ? _value.is_primary
          : is_primary // ignore: cast_nullable_to_non_nullable
              as bool,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String?,
      created_at: freezed == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String?,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryAddressDataImpl implements _DeliveryAddressData {
  _$DeliveryAddressDataImpl(
      {required this.id,
      required this.name,
      required this.phone,
      required this.email,
      required this.city,
      required this.postal_code,
      required this.address,
      required this.notes,
      required this.user_id,
      required this.is_primary,
      required this.latitude,
      required this.longitude,
      required this.created_at,
      required this.updated_at,
      required this.deleted_at});

  factory _$DeliveryAddressDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryAddressDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String phone;
  @override
  final String email;
  @override
  final String city;
  @override
  final String? postal_code;
  @override
  final String? address;
  @override
  final String? notes;
  @override
  final String user_id;
  @override
  final bool is_primary;
  @override
  final String? latitude;
  @override
  final String? longitude;
  @override
  final String? created_at;
  @override
  final String? updated_at;
  @override
  final String? deleted_at;

  @override
  String toString() {
    return 'DeliveryAddressData(id: $id, name: $name, phone: $phone, email: $email, city: $city, postal_code: $postal_code, address: $address, notes: $notes, user_id: $user_id, is_primary: $is_primary, latitude: $latitude, longitude: $longitude, created_at: $created_at, updated_at: $updated_at, deleted_at: $deleted_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryAddressDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.postal_code, postal_code) ||
                other.postal_code == postal_code) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.is_primary, is_primary) ||
                other.is_primary == is_primary) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.updated_at, updated_at) ||
                other.updated_at == updated_at) &&
            (identical(other.deleted_at, deleted_at) ||
                other.deleted_at == deleted_at));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      phone,
      email,
      city,
      postal_code,
      address,
      notes,
      user_id,
      is_primary,
      latitude,
      longitude,
      created_at,
      updated_at,
      deleted_at);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryAddressDataImplCopyWith<_$DeliveryAddressDataImpl> get copyWith =>
      __$$DeliveryAddressDataImplCopyWithImpl<_$DeliveryAddressDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryAddressDataImplToJson(
      this,
    );
  }
}

abstract class _DeliveryAddressData implements DeliveryAddressData {
  factory _DeliveryAddressData(
      {required final String id,
      required final String name,
      required final String phone,
      required final String email,
      required final String city,
      required final String? postal_code,
      required final String? address,
      required final String? notes,
      required final String user_id,
      required final bool is_primary,
      required final String? latitude,
      required final String? longitude,
      required final String? created_at,
      required final String? updated_at,
      required final String? deleted_at}) = _$DeliveryAddressDataImpl;

  factory _DeliveryAddressData.fromJson(Map<String, dynamic> json) =
      _$DeliveryAddressDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get phone;
  @override
  String get email;
  @override
  String get city;
  @override
  String? get postal_code;
  @override
  String? get address;
  @override
  String? get notes;
  @override
  String get user_id;
  @override
  bool get is_primary;
  @override
  String? get latitude;
  @override
  String? get longitude;
  @override
  String? get created_at;
  @override
  String? get updated_at;
  @override
  String? get deleted_at;
  @override
  @JsonKey(ignore: true)
  _$$DeliveryAddressDataImplCopyWith<_$DeliveryAddressDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
