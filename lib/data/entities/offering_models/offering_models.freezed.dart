// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offering_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OfferingModels _$OfferingModelsFromJson(Map<String, dynamic> json) {
  return _OfferingModels.fromJson(json);
}

/// @nodoc
mixin _$OfferingModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<OfferingData>? get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OfferingModelsCopyWith<OfferingModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfferingModelsCopyWith<$Res> {
  factory $OfferingModelsCopyWith(
          OfferingModels value, $Res Function(OfferingModels) then) =
      _$OfferingModelsCopyWithImpl<$Res, OfferingModels>;
  @useResult
  $Res call({bool status, String message, List<OfferingData>? result});
}

/// @nodoc
class _$OfferingModelsCopyWithImpl<$Res, $Val extends OfferingModels>
    implements $OfferingModelsCopyWith<$Res> {
  _$OfferingModelsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = freezed,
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
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as List<OfferingData>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfferingModelsImplCopyWith<$Res>
    implements $OfferingModelsCopyWith<$Res> {
  factory _$$OfferingModelsImplCopyWith(_$OfferingModelsImpl value,
          $Res Function(_$OfferingModelsImpl) then) =
      __$$OfferingModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<OfferingData>? result});
}

/// @nodoc
class __$$OfferingModelsImplCopyWithImpl<$Res>
    extends _$OfferingModelsCopyWithImpl<$Res, _$OfferingModelsImpl>
    implements _$$OfferingModelsImplCopyWith<$Res> {
  __$$OfferingModelsImplCopyWithImpl(
      _$OfferingModelsImpl _value, $Res Function(_$OfferingModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = freezed,
  }) {
    return _then(_$OfferingModelsImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      result: freezed == result
          ? _value._result
          : result // ignore: cast_nullable_to_non_nullable
              as List<OfferingData>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfferingModelsImpl implements _OfferingModels {
  _$OfferingModelsImpl(
      {required this.status,
      required this.message,
      required final List<OfferingData>? result})
      : _result = result;

  factory _$OfferingModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfferingModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<OfferingData>? _result;
  @override
  List<OfferingData>? get result {
    final value = _result;
    if (value == null) return null;
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'OfferingModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfferingModelsImpl &&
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
  _$$OfferingModelsImplCopyWith<_$OfferingModelsImpl> get copyWith =>
      __$$OfferingModelsImplCopyWithImpl<_$OfferingModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfferingModelsImplToJson(
      this,
    );
  }
}

abstract class _OfferingModels implements OfferingModels {
  factory _OfferingModels(
      {required final bool status,
      required final String message,
      required final List<OfferingData>? result}) = _$OfferingModelsImpl;

  factory _OfferingModels.fromJson(Map<String, dynamic> json) =
      _$OfferingModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<OfferingData>? get result;
  @override
  @JsonKey(ignore: true)
  _$$OfferingModelsImplCopyWith<_$OfferingModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OfferingData _$OfferingDataFromJson(Map<String, dynamic> json) {
  return _OfferingData.fromJson(json);
}

/// @nodoc
mixin _$OfferingData {
  String get id => throw _privateConstructorUsedError;
  String get chat_id => throw _privateConstructorUsedError;
  int get value => throw _privateConstructorUsedError;
  String get buyer_id => throw _privateConstructorUsedError;
  int get status => throw _privateConstructorUsedError;
  String get product_id => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OfferingDataCopyWith<OfferingData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfferingDataCopyWith<$Res> {
  factory $OfferingDataCopyWith(
          OfferingData value, $Res Function(OfferingData) then) =
      _$OfferingDataCopyWithImpl<$Res, OfferingData>;
  @useResult
  $Res call(
      {String id,
      String chat_id,
      int value,
      String buyer_id,
      int status,
      String product_id,
      String created_at});
}

/// @nodoc
class _$OfferingDataCopyWithImpl<$Res, $Val extends OfferingData>
    implements $OfferingDataCopyWith<$Res> {
  _$OfferingDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? chat_id = null,
    Object? value = null,
    Object? buyer_id = null,
    Object? status = null,
    Object? product_id = null,
    Object? created_at = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      chat_id: null == chat_id
          ? _value.chat_id
          : chat_id // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
      buyer_id: null == buyer_id
          ? _value.buyer_id
          : buyer_id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfferingDataImplCopyWith<$Res>
    implements $OfferingDataCopyWith<$Res> {
  factory _$$OfferingDataImplCopyWith(
          _$OfferingDataImpl value, $Res Function(_$OfferingDataImpl) then) =
      __$$OfferingDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String chat_id,
      int value,
      String buyer_id,
      int status,
      String product_id,
      String created_at});
}

/// @nodoc
class __$$OfferingDataImplCopyWithImpl<$Res>
    extends _$OfferingDataCopyWithImpl<$Res, _$OfferingDataImpl>
    implements _$$OfferingDataImplCopyWith<$Res> {
  __$$OfferingDataImplCopyWithImpl(
      _$OfferingDataImpl _value, $Res Function(_$OfferingDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? chat_id = null,
    Object? value = null,
    Object? buyer_id = null,
    Object? status = null,
    Object? product_id = null,
    Object? created_at = null,
  }) {
    return _then(_$OfferingDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      chat_id: null == chat_id
          ? _value.chat_id
          : chat_id // ignore: cast_nullable_to_non_nullable
              as String,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
      buyer_id: null == buyer_id
          ? _value.buyer_id
          : buyer_id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfferingDataImpl implements _OfferingData {
  _$OfferingDataImpl(
      {required this.id,
      required this.chat_id,
      required this.value,
      required this.buyer_id,
      required this.status,
      required this.product_id,
      required this.created_at});

  factory _$OfferingDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfferingDataImplFromJson(json);

  @override
  final String id;
  @override
  final String chat_id;
  @override
  final int value;
  @override
  final String buyer_id;
  @override
  final int status;
  @override
  final String product_id;
  @override
  final String created_at;

  @override
  String toString() {
    return 'OfferingData(id: $id, chat_id: $chat_id, value: $value, buyer_id: $buyer_id, status: $status, product_id: $product_id, created_at: $created_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfferingDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.chat_id, chat_id) || other.chat_id == chat_id) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.buyer_id, buyer_id) ||
                other.buyer_id == buyer_id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, chat_id, value, buyer_id,
      status, product_id, created_at);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OfferingDataImplCopyWith<_$OfferingDataImpl> get copyWith =>
      __$$OfferingDataImplCopyWithImpl<_$OfferingDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfferingDataImplToJson(
      this,
    );
  }
}

abstract class _OfferingData implements OfferingData {
  factory _OfferingData(
      {required final String id,
      required final String chat_id,
      required final int value,
      required final String buyer_id,
      required final int status,
      required final String product_id,
      required final String created_at}) = _$OfferingDataImpl;

  factory _OfferingData.fromJson(Map<String, dynamic> json) =
      _$OfferingDataImpl.fromJson;

  @override
  String get id;
  @override
  String get chat_id;
  @override
  int get value;
  @override
  String get buyer_id;
  @override
  int get status;
  @override
  String get product_id;
  @override
  String get created_at;
  @override
  @JsonKey(ignore: true)
  _$$OfferingDataImplCopyWith<_$OfferingDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
