// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MaterialModels _$MaterialModelsFromJson(Map<String, dynamic> json) {
  return _MaterialModels.fromJson(json);
}

/// @nodoc
mixin _$MaterialModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<MaterialData> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MaterialModelsCopyWith<MaterialModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaterialModelsCopyWith<$Res> {
  factory $MaterialModelsCopyWith(
          MaterialModels value, $Res Function(MaterialModels) then) =
      _$MaterialModelsCopyWithImpl<$Res, MaterialModels>;
  @useResult
  $Res call({bool status, String message, List<MaterialData> result});
}

/// @nodoc
class _$MaterialModelsCopyWithImpl<$Res, $Val extends MaterialModels>
    implements $MaterialModelsCopyWith<$Res> {
  _$MaterialModelsCopyWithImpl(this._value, this._then);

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
              as List<MaterialData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MaterialModelsImplCopyWith<$Res>
    implements $MaterialModelsCopyWith<$Res> {
  factory _$$MaterialModelsImplCopyWith(_$MaterialModelsImpl value,
          $Res Function(_$MaterialModelsImpl) then) =
      __$$MaterialModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<MaterialData> result});
}

/// @nodoc
class __$$MaterialModelsImplCopyWithImpl<$Res>
    extends _$MaterialModelsCopyWithImpl<$Res, _$MaterialModelsImpl>
    implements _$$MaterialModelsImplCopyWith<$Res> {
  __$$MaterialModelsImplCopyWithImpl(
      _$MaterialModelsImpl _value, $Res Function(_$MaterialModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$MaterialModelsImpl(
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
              as List<MaterialData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MaterialModelsImpl
    with DiagnosticableTreeMixin
    implements _MaterialModels {
  _$MaterialModelsImpl(
      {required this.status,
      required this.message,
      required final List<MaterialData> result})
      : _result = result;

  factory _$MaterialModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaterialModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<MaterialData> _result;
  @override
  List<MaterialData> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MaterialModels(status: $status, message: $message, result: $result)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MaterialModels'))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('message', message))
      ..add(DiagnosticsProperty('result', result));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaterialModelsImpl &&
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
  _$$MaterialModelsImplCopyWith<_$MaterialModelsImpl> get copyWith =>
      __$$MaterialModelsImplCopyWithImpl<_$MaterialModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaterialModelsImplToJson(
      this,
    );
  }
}

abstract class _MaterialModels implements MaterialModels {
  factory _MaterialModels(
      {required final bool status,
      required final String message,
      required final List<MaterialData> result}) = _$MaterialModelsImpl;

  factory _MaterialModels.fromJson(Map<String, dynamic> json) =
      _$MaterialModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<MaterialData> get result;
  @override
  @JsonKey(ignore: true)
  _$$MaterialModelsImplCopyWith<_$MaterialModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaterialData _$MaterialDataFromJson(Map<String, dynamic> json) {
  return _MaterialData.fromJson(json);
}

/// @nodoc
mixin _$MaterialData {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MaterialDataCopyWith<MaterialData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaterialDataCopyWith<$Res> {
  factory $MaterialDataCopyWith(
          MaterialData value, $Res Function(MaterialData) then) =
      _$MaterialDataCopyWithImpl<$Res, MaterialData>;
  @useResult
  $Res call({String id, String name, String code});
}

/// @nodoc
class _$MaterialDataCopyWithImpl<$Res, $Val extends MaterialData>
    implements $MaterialDataCopyWith<$Res> {
  _$MaterialDataCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MaterialDataImplCopyWith<$Res>
    implements $MaterialDataCopyWith<$Res> {
  factory _$$MaterialDataImplCopyWith(
          _$MaterialDataImpl value, $Res Function(_$MaterialDataImpl) then) =
      __$$MaterialDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, String code});
}

/// @nodoc
class __$$MaterialDataImplCopyWithImpl<$Res>
    extends _$MaterialDataCopyWithImpl<$Res, _$MaterialDataImpl>
    implements _$$MaterialDataImplCopyWith<$Res> {
  __$$MaterialDataImplCopyWithImpl(
      _$MaterialDataImpl _value, $Res Function(_$MaterialDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
  }) {
    return _then(_$MaterialDataImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MaterialDataImpl with DiagnosticableTreeMixin implements _MaterialData {
  const _$MaterialDataImpl(
      {required this.id, required this.name, required this.code});

  factory _$MaterialDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaterialDataImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String code;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MaterialData(id: $id, name: $name, code: $code)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MaterialData'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('code', code));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaterialDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MaterialDataImplCopyWith<_$MaterialDataImpl> get copyWith =>
      __$$MaterialDataImplCopyWithImpl<_$MaterialDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaterialDataImplToJson(
      this,
    );
  }
}

abstract class _MaterialData implements MaterialData {
  const factory _MaterialData(
      {required final String id,
      required final String name,
      required final String code}) = _$MaterialDataImpl;

  factory _MaterialData.fromJson(Map<String, dynamic> json) =
      _$MaterialDataImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$MaterialDataImplCopyWith<_$MaterialDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
