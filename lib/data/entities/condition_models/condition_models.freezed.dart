// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'condition_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ConditionModels _$ConditionModelsFromJson(Map<String, dynamic> json) {
  return _ConditionModels.fromJson(json);
}

/// @nodoc
mixin _$ConditionModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<ConditionData> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConditionModelsCopyWith<ConditionModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConditionModelsCopyWith<$Res> {
  factory $ConditionModelsCopyWith(
          ConditionModels value, $Res Function(ConditionModels) then) =
      _$ConditionModelsCopyWithImpl<$Res, ConditionModels>;
  @useResult
  $Res call({bool status, String message, List<ConditionData> result});
}

/// @nodoc
class _$ConditionModelsCopyWithImpl<$Res, $Val extends ConditionModels>
    implements $ConditionModelsCopyWith<$Res> {
  _$ConditionModelsCopyWithImpl(this._value, this._then);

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
              as List<ConditionData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConditionModelsImplCopyWith<$Res>
    implements $ConditionModelsCopyWith<$Res> {
  factory _$$ConditionModelsImplCopyWith(_$ConditionModelsImpl value,
          $Res Function(_$ConditionModelsImpl) then) =
      __$$ConditionModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<ConditionData> result});
}

/// @nodoc
class __$$ConditionModelsImplCopyWithImpl<$Res>
    extends _$ConditionModelsCopyWithImpl<$Res, _$ConditionModelsImpl>
    implements _$$ConditionModelsImplCopyWith<$Res> {
  __$$ConditionModelsImplCopyWithImpl(
      _$ConditionModelsImpl _value, $Res Function(_$ConditionModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$ConditionModelsImpl(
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
              as List<ConditionData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConditionModelsImpl implements _ConditionModels {
  _$ConditionModelsImpl(
      {required this.status,
      required this.message,
      required final List<ConditionData> result})
      : _result = result;

  factory _$ConditionModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConditionModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<ConditionData> _result;
  @override
  List<ConditionData> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'ConditionModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConditionModelsImpl &&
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
  _$$ConditionModelsImplCopyWith<_$ConditionModelsImpl> get copyWith =>
      __$$ConditionModelsImplCopyWithImpl<_$ConditionModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConditionModelsImplToJson(
      this,
    );
  }
}

abstract class _ConditionModels implements ConditionModels {
  factory _ConditionModels(
      {required final bool status,
      required final String message,
      required final List<ConditionData> result}) = _$ConditionModelsImpl;

  factory _ConditionModels.fromJson(Map<String, dynamic> json) =
      _$ConditionModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<ConditionData> get result;
  @override
  @JsonKey(ignore: true)
  _$$ConditionModelsImplCopyWith<_$ConditionModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConditionData _$ConditionDataFromJson(Map<String, dynamic> json) {
  return _ConditionData.fromJson(json);
}

/// @nodoc
mixin _$ConditionData {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConditionDataCopyWith<ConditionData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConditionDataCopyWith<$Res> {
  factory $ConditionDataCopyWith(
          ConditionData value, $Res Function(ConditionData) then) =
      _$ConditionDataCopyWithImpl<$Res, ConditionData>;
  @useResult
  $Res call({String id, String title, String code});
}

/// @nodoc
class _$ConditionDataCopyWithImpl<$Res, $Val extends ConditionData>
    implements $ConditionDataCopyWith<$Res> {
  _$ConditionDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConditionDataImplCopyWith<$Res>
    implements $ConditionDataCopyWith<$Res> {
  factory _$$ConditionDataImplCopyWith(
          _$ConditionDataImpl value, $Res Function(_$ConditionDataImpl) then) =
      __$$ConditionDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String title, String code});
}

/// @nodoc
class __$$ConditionDataImplCopyWithImpl<$Res>
    extends _$ConditionDataCopyWithImpl<$Res, _$ConditionDataImpl>
    implements _$$ConditionDataImplCopyWith<$Res> {
  __$$ConditionDataImplCopyWithImpl(
      _$ConditionDataImpl _value, $Res Function(_$ConditionDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? code = null,
  }) {
    return _then(_$ConditionDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConditionDataImpl implements _ConditionData {
  _$ConditionDataImpl(
      {required this.id, required this.title, required this.code});

  factory _$ConditionDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConditionDataImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String code;

  @override
  String toString() {
    return 'ConditionData(id: $id, title: $title, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConditionDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConditionDataImplCopyWith<_$ConditionDataImpl> get copyWith =>
      __$$ConditionDataImplCopyWithImpl<_$ConditionDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConditionDataImplToJson(
      this,
    );
  }
}

abstract class _ConditionData implements ConditionData {
  factory _ConditionData(
      {required final String id,
      required final String title,
      required final String code}) = _$ConditionDataImpl;

  factory _ConditionData.fromJson(Map<String, dynamic> json) =
      _$ConditionDataImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$ConditionDataImplCopyWith<_$ConditionDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
