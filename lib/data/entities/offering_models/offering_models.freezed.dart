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
  int get id => throw _privateConstructorUsedError;
  String get offer_price => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get firebase_id => throw _privateConstructorUsedError;
  int get product_id => throw _privateConstructorUsedError;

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
  $Res call(
      {int id,
      String offer_price,
      String status,
      String firebase_id,
      int product_id});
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
    Object? id = null,
    Object? offer_price = null,
    Object? status = null,
    Object? firebase_id = null,
    Object? product_id = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      offer_price: null == offer_price
          ? _value.offer_price
          : offer_price // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      firebase_id: null == firebase_id
          ? _value.firebase_id
          : firebase_id // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as int,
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
  $Res call(
      {int id,
      String offer_price,
      String status,
      String firebase_id,
      int product_id});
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
    Object? id = null,
    Object? offer_price = null,
    Object? status = null,
    Object? firebase_id = null,
    Object? product_id = null,
  }) {
    return _then(_$OfferingModelsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      offer_price: null == offer_price
          ? _value.offer_price
          : offer_price // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      firebase_id: null == firebase_id
          ? _value.firebase_id
          : firebase_id // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfferingModelsImpl implements _OfferingModels {
  _$OfferingModelsImpl(
      {required this.id,
      required this.offer_price,
      required this.status,
      required this.firebase_id,
      required this.product_id});

  factory _$OfferingModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfferingModelsImplFromJson(json);

  @override
  final int id;
  @override
  final String offer_price;
  @override
  final String status;
  @override
  final String firebase_id;
  @override
  final int product_id;

  @override
  String toString() {
    return 'OfferingModels(id: $id, offer_price: $offer_price, status: $status, firebase_id: $firebase_id, product_id: $product_id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfferingModelsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.offer_price, offer_price) ||
                other.offer_price == offer_price) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.firebase_id, firebase_id) ||
                other.firebase_id == firebase_id) &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, offer_price, status, firebase_id, product_id);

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
      {required final int id,
      required final String offer_price,
      required final String status,
      required final String firebase_id,
      required final int product_id}) = _$OfferingModelsImpl;

  factory _OfferingModels.fromJson(Map<String, dynamic> json) =
      _$OfferingModelsImpl.fromJson;

  @override
  int get id;
  @override
  String get offer_price;
  @override
  String get status;
  @override
  String get firebase_id;
  @override
  int get product_id;
  @override
  @JsonKey(ignore: true)
  _$$OfferingModelsImplCopyWith<_$OfferingModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
