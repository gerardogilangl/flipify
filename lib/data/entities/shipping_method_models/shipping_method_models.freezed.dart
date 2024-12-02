// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shipping_method_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ShippingMethodModels _$ShippingMethodModelsFromJson(Map<String, dynamic> json) {
  return _ShippingMethodModels.fromJson(json);
}

/// @nodoc
mixin _$ShippingMethodModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<ShippingMethodData> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShippingMethodModelsCopyWith<ShippingMethodModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShippingMethodModelsCopyWith<$Res> {
  factory $ShippingMethodModelsCopyWith(ShippingMethodModels value,
          $Res Function(ShippingMethodModels) then) =
      _$ShippingMethodModelsCopyWithImpl<$Res, ShippingMethodModels>;
  @useResult
  $Res call({bool status, String message, List<ShippingMethodData> result});
}

/// @nodoc
class _$ShippingMethodModelsCopyWithImpl<$Res,
        $Val extends ShippingMethodModels>
    implements $ShippingMethodModelsCopyWith<$Res> {
  _$ShippingMethodModelsCopyWithImpl(this._value, this._then);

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
              as List<ShippingMethodData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShippingMethodModelsImplCopyWith<$Res>
    implements $ShippingMethodModelsCopyWith<$Res> {
  factory _$$ShippingMethodModelsImplCopyWith(_$ShippingMethodModelsImpl value,
          $Res Function(_$ShippingMethodModelsImpl) then) =
      __$$ShippingMethodModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<ShippingMethodData> result});
}

/// @nodoc
class __$$ShippingMethodModelsImplCopyWithImpl<$Res>
    extends _$ShippingMethodModelsCopyWithImpl<$Res, _$ShippingMethodModelsImpl>
    implements _$$ShippingMethodModelsImplCopyWith<$Res> {
  __$$ShippingMethodModelsImplCopyWithImpl(_$ShippingMethodModelsImpl _value,
      $Res Function(_$ShippingMethodModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$ShippingMethodModelsImpl(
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
              as List<ShippingMethodData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShippingMethodModelsImpl implements _ShippingMethodModels {
  _$ShippingMethodModelsImpl(
      {required this.status,
      required this.message,
      required final List<ShippingMethodData> result})
      : _result = result;

  factory _$ShippingMethodModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShippingMethodModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<ShippingMethodData> _result;
  @override
  List<ShippingMethodData> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'ShippingMethodModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShippingMethodModelsImpl &&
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
  _$$ShippingMethodModelsImplCopyWith<_$ShippingMethodModelsImpl>
      get copyWith =>
          __$$ShippingMethodModelsImplCopyWithImpl<_$ShippingMethodModelsImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShippingMethodModelsImplToJson(
      this,
    );
  }
}

abstract class _ShippingMethodModels implements ShippingMethodModels {
  factory _ShippingMethodModels(
          {required final bool status,
          required final String message,
          required final List<ShippingMethodData> result}) =
      _$ShippingMethodModelsImpl;

  factory _ShippingMethodModels.fromJson(Map<String, dynamic> json) =
      _$ShippingMethodModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<ShippingMethodData> get result;
  @override
  @JsonKey(ignore: true)
  _$$ShippingMethodModelsImplCopyWith<_$ShippingMethodModelsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ShippingMethodData _$ShippingMethodDataFromJson(Map<String, dynamic> json) {
  return _ShippingMethodData.fromJson(json);
}

/// @nodoc
mixin _$ShippingMethodData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShippingMethodDataCopyWith<ShippingMethodData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShippingMethodDataCopyWith<$Res> {
  factory $ShippingMethodDataCopyWith(
          ShippingMethodData value, $Res Function(ShippingMethodData) then) =
      _$ShippingMethodDataCopyWithImpl<$Res, ShippingMethodData>;
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String image,
      String created_at,
      String? updated_at});
}

/// @nodoc
class _$ShippingMethodDataCopyWithImpl<$Res, $Val extends ShippingMethodData>
    implements $ShippingMethodDataCopyWith<$Res> {
  _$ShippingMethodDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? image = null,
    Object? created_at = null,
    Object? updated_at = freezed,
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
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShippingMethodDataImplCopyWith<$Res>
    implements $ShippingMethodDataCopyWith<$Res> {
  factory _$$ShippingMethodDataImplCopyWith(_$ShippingMethodDataImpl value,
          $Res Function(_$ShippingMethodDataImpl) then) =
      __$$ShippingMethodDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String code,
      String image,
      String created_at,
      String? updated_at});
}

/// @nodoc
class __$$ShippingMethodDataImplCopyWithImpl<$Res>
    extends _$ShippingMethodDataCopyWithImpl<$Res, _$ShippingMethodDataImpl>
    implements _$$ShippingMethodDataImplCopyWith<$Res> {
  __$$ShippingMethodDataImplCopyWithImpl(_$ShippingMethodDataImpl _value,
      $Res Function(_$ShippingMethodDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? image = null,
    Object? created_at = null,
    Object? updated_at = freezed,
  }) {
    return _then(_$ShippingMethodDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShippingMethodDataImpl implements _ShippingMethodData {
  _$ShippingMethodDataImpl(
      {required this.id,
      required this.name,
      required this.code,
      required this.image,
      required this.created_at,
      required this.updated_at});

  factory _$ShippingMethodDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShippingMethodDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String image;
  @override
  final String created_at;
  @override
  final String? updated_at;

  @override
  String toString() {
    return 'ShippingMethodData(id: $id, name: $name, code: $code, image: $image, created_at: $created_at, updated_at: $updated_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShippingMethodDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.updated_at, updated_at) ||
                other.updated_at == updated_at));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, code, image, created_at, updated_at);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShippingMethodDataImplCopyWith<_$ShippingMethodDataImpl> get copyWith =>
      __$$ShippingMethodDataImplCopyWithImpl<_$ShippingMethodDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShippingMethodDataImplToJson(
      this,
    );
  }
}

abstract class _ShippingMethodData implements ShippingMethodData {
  factory _ShippingMethodData(
      {required final String id,
      required final String name,
      required final String code,
      required final String image,
      required final String created_at,
      required final String? updated_at}) = _$ShippingMethodDataImpl;

  factory _ShippingMethodData.fromJson(Map<String, dynamic> json) =
      _$ShippingMethodDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String get image;
  @override
  String get created_at;
  @override
  String? get updated_at;
  @override
  @JsonKey(ignore: true)
  _$$ShippingMethodDataImplCopyWith<_$ShippingMethodDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
