// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductModels _$ProductModelsFromJson(Map<String, dynamic> json) {
  return _ProductModels.fromJson(json);
}

/// @nodoc
mixin _$ProductModels {
  @HiveField(0)
  bool get status => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  List<ProductData> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductModelsCopyWith<ProductModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductModelsCopyWith<$Res> {
  factory $ProductModelsCopyWith(
          ProductModels value, $Res Function(ProductModels) then) =
      _$ProductModelsCopyWithImpl<$Res, ProductModels>;
  @useResult
  $Res call(
      {@HiveField(0) bool status,
      @HiveField(1) String message,
      @HiveField(2) List<ProductData> result});
}

/// @nodoc
class _$ProductModelsCopyWithImpl<$Res, $Val extends ProductModels>
    implements $ProductModelsCopyWith<$Res> {
  _$ProductModelsCopyWithImpl(this._value, this._then);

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
              as List<ProductData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductModelsImplCopyWith<$Res>
    implements $ProductModelsCopyWith<$Res> {
  factory _$$ProductModelsImplCopyWith(
          _$ProductModelsImpl value, $Res Function(_$ProductModelsImpl) then) =
      __$$ProductModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool status,
      @HiveField(1) String message,
      @HiveField(2) List<ProductData> result});
}

/// @nodoc
class __$$ProductModelsImplCopyWithImpl<$Res>
    extends _$ProductModelsCopyWithImpl<$Res, _$ProductModelsImpl>
    implements _$$ProductModelsImplCopyWith<$Res> {
  __$$ProductModelsImplCopyWithImpl(
      _$ProductModelsImpl _value, $Res Function(_$ProductModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$ProductModelsImpl(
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
              as List<ProductData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 1)
class _$ProductModelsImpl extends _ProductModels {
  _$ProductModelsImpl(
      {@HiveField(0) required this.status,
      @HiveField(1) required this.message,
      @HiveField(2) required final List<ProductData> result})
      : _result = result,
        super._();

  factory _$ProductModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductModelsImplFromJson(json);

  @override
  @HiveField(0)
  final bool status;
  @override
  @HiveField(1)
  final String message;
  final List<ProductData> _result;
  @override
  @HiveField(2)
  List<ProductData> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'ProductModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductModelsImpl &&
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
  _$$ProductModelsImplCopyWith<_$ProductModelsImpl> get copyWith =>
      __$$ProductModelsImplCopyWithImpl<_$ProductModelsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductModelsImplToJson(
      this,
    );
  }
}

abstract class _ProductModels extends ProductModels {
  factory _ProductModels(
          {@HiveField(0) required final bool status,
          @HiveField(1) required final String message,
          @HiveField(2) required final List<ProductData> result}) =
      _$ProductModelsImpl;
  _ProductModels._() : super._();

  factory _ProductModels.fromJson(Map<String, dynamic> json) =
      _$ProductModelsImpl.fromJson;

  @override
  @HiveField(0)
  bool get status;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  List<ProductData> get result;
  @override
  @JsonKey(ignore: true)
  _$$ProductModelsImplCopyWith<_$ProductModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductData _$ProductDataFromJson(Map<String, dynamic> json) {
  return _ProductData.fromJson(json);
}

/// @nodoc
mixin _$ProductData {
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;
  @HiveField(1)
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  @HiveField(2)
  String get title => throw _privateConstructorUsedError;
  @HiveField(3)
  String get description => throw _privateConstructorUsedError;
  @HiveField(4)
  String get price => throw _privateConstructorUsedError;
  @HiveField(5)
  @JsonKey(name: 'width')
  String? get width => throw _privateConstructorUsedError;
  @HiveField(6)
  @JsonKey(name: 'height')
  String? get height => throw _privateConstructorUsedError;
  @HiveField(7)
  @JsonKey(name: 'length')
  String? get length => throw _privateConstructorUsedError;
  @HiveField(8)
  @JsonKey(name: 'weight')
  String? get weight => throw _privateConstructorUsedError;
  @HiveField(9)
  @JsonKey(name: 'brand_id')
  String? get brandId => throw _privateConstructorUsedError;
  @HiveField(10)
  @JsonKey(name: 'material_id')
  String? get materialId => throw _privateConstructorUsedError;
  @HiveField(12)
  int? get sku => throw _privateConstructorUsedError;
  @HiveField(13)
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @HiveField(14)
  @JsonKey(name: 'deleted_at')
  String? get deletedAt => throw _privateConstructorUsedError;
  @HiveField(15)
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;
  @HiveField(16)
  @JsonKey(name: 'condition_id')
  String get conditionId => throw _privateConstructorUsedError;
  @HiveField(17)
  @JsonKey(name: 'image')
  List<String?> get image => throw _privateConstructorUsedError;
  @HiveField(18)
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @HiveField(19)
  @JsonKey(name: 'category_name')
  String? get categoryName => throw _privateConstructorUsedError;
  @HiveField(20)
  @JsonKey(name: 'condition_name')
  String? get conditionName => throw _privateConstructorUsedError;
  @HiveField(21)
  @JsonKey(name: 'condition_code')
  String? get conditionCode => throw _privateConstructorUsedError;
  @HiveField(22)
  @JsonKey(name: 'seller_firstname')
  String? get sellerFirstName => throw _privateConstructorUsedError;
  @HiveField(23)
  @JsonKey(name: 'seller_lastname')
  String? get sellerLastName => throw _privateConstructorUsedError;
  @HiveField(24)
  @JsonKey(name: 'seller_joindate')
  String? get sellerJoindate => throw _privateConstructorUsedError;
  @HiveField(25)
  @JsonKey(name: 'brand_name')
  String? get brandName => throw _privateConstructorUsedError;
  @HiveField(26)
  @JsonKey(name: 'material_name')
  String? get materialName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductDataCopyWith<ProductData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductDataCopyWith<$Res> {
  factory $ProductDataCopyWith(
          ProductData value, $Res Function(ProductData) then) =
      _$ProductDataCopyWithImpl<$Res, ProductData>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) @JsonKey(name: 'category_id') String categoryId,
      @HiveField(2) String title,
      @HiveField(3) String description,
      @HiveField(4) String price,
      @HiveField(5) @JsonKey(name: 'width') String? width,
      @HiveField(6) @JsonKey(name: 'height') String? height,
      @HiveField(7) @JsonKey(name: 'length') String? length,
      @HiveField(8) @JsonKey(name: 'weight') String? weight,
      @HiveField(9) @JsonKey(name: 'brand_id') String? brandId,
      @HiveField(10) @JsonKey(name: 'material_id') String? materialId,
      @HiveField(12) int? sku,
      @HiveField(13) @JsonKey(name: 'created_at') String? createdAt,
      @HiveField(14) @JsonKey(name: 'deleted_at') String? deletedAt,
      @HiveField(15) @JsonKey(name: 'updated_at') String? updatedAt,
      @HiveField(16) @JsonKey(name: 'condition_id') String conditionId,
      @HiveField(17) @JsonKey(name: 'image') List<String?> image,
      @HiveField(18) @JsonKey(name: 'user_id') String userId,
      @HiveField(19) @JsonKey(name: 'category_name') String? categoryName,
      @HiveField(20) @JsonKey(name: 'condition_name') String? conditionName,
      @HiveField(21) @JsonKey(name: 'condition_code') String? conditionCode,
      @HiveField(22) @JsonKey(name: 'seller_firstname') String? sellerFirstName,
      @HiveField(23) @JsonKey(name: 'seller_lastname') String? sellerLastName,
      @HiveField(24) @JsonKey(name: 'seller_joindate') String? sellerJoindate,
      @HiveField(25) @JsonKey(name: 'brand_name') String? brandName,
      @HiveField(26) @JsonKey(name: 'material_name') String? materialName});
}

/// @nodoc
class _$ProductDataCopyWithImpl<$Res, $Val extends ProductData>
    implements $ProductDataCopyWith<$Res> {
  _$ProductDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? width = freezed,
    Object? height = freezed,
    Object? length = freezed,
    Object? weight = freezed,
    Object? brandId = freezed,
    Object? materialId = freezed,
    Object? sku = freezed,
    Object? createdAt = freezed,
    Object? deletedAt = freezed,
    Object? updatedAt = freezed,
    Object? conditionId = null,
    Object? image = null,
    Object? userId = null,
    Object? categoryName = freezed,
    Object? conditionName = freezed,
    Object? conditionCode = freezed,
    Object? sellerFirstName = freezed,
    Object? sellerLastName = freezed,
    Object? sellerJoindate = freezed,
    Object? brandName = freezed,
    Object? materialName = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
      width: freezed == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
      length: freezed == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      brandId: freezed == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as String?,
      materialId: freezed == materialId
          ? _value.materialId
          : materialId // ignore: cast_nullable_to_non_nullable
              as String?,
      sku: freezed == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      conditionId: null == conditionId
          ? _value.conditionId
          : conditionId // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as List<String?>,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      categoryName: freezed == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String?,
      conditionName: freezed == conditionName
          ? _value.conditionName
          : conditionName // ignore: cast_nullable_to_non_nullable
              as String?,
      conditionCode: freezed == conditionCode
          ? _value.conditionCode
          : conditionCode // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerFirstName: freezed == sellerFirstName
          ? _value.sellerFirstName
          : sellerFirstName // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerLastName: freezed == sellerLastName
          ? _value.sellerLastName
          : sellerLastName // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerJoindate: freezed == sellerJoindate
          ? _value.sellerJoindate
          : sellerJoindate // ignore: cast_nullable_to_non_nullable
              as String?,
      brandName: freezed == brandName
          ? _value.brandName
          : brandName // ignore: cast_nullable_to_non_nullable
              as String?,
      materialName: freezed == materialName
          ? _value.materialName
          : materialName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductDataImplCopyWith<$Res>
    implements $ProductDataCopyWith<$Res> {
  factory _$$ProductDataImplCopyWith(
          _$ProductDataImpl value, $Res Function(_$ProductDataImpl) then) =
      __$$ProductDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) @JsonKey(name: 'category_id') String categoryId,
      @HiveField(2) String title,
      @HiveField(3) String description,
      @HiveField(4) String price,
      @HiveField(5) @JsonKey(name: 'width') String? width,
      @HiveField(6) @JsonKey(name: 'height') String? height,
      @HiveField(7) @JsonKey(name: 'length') String? length,
      @HiveField(8) @JsonKey(name: 'weight') String? weight,
      @HiveField(9) @JsonKey(name: 'brand_id') String? brandId,
      @HiveField(10) @JsonKey(name: 'material_id') String? materialId,
      @HiveField(12) int? sku,
      @HiveField(13) @JsonKey(name: 'created_at') String? createdAt,
      @HiveField(14) @JsonKey(name: 'deleted_at') String? deletedAt,
      @HiveField(15) @JsonKey(name: 'updated_at') String? updatedAt,
      @HiveField(16) @JsonKey(name: 'condition_id') String conditionId,
      @HiveField(17) @JsonKey(name: 'image') List<String?> image,
      @HiveField(18) @JsonKey(name: 'user_id') String userId,
      @HiveField(19) @JsonKey(name: 'category_name') String? categoryName,
      @HiveField(20) @JsonKey(name: 'condition_name') String? conditionName,
      @HiveField(21) @JsonKey(name: 'condition_code') String? conditionCode,
      @HiveField(22) @JsonKey(name: 'seller_firstname') String? sellerFirstName,
      @HiveField(23) @JsonKey(name: 'seller_lastname') String? sellerLastName,
      @HiveField(24) @JsonKey(name: 'seller_joindate') String? sellerJoindate,
      @HiveField(25) @JsonKey(name: 'brand_name') String? brandName,
      @HiveField(26) @JsonKey(name: 'material_name') String? materialName});
}

/// @nodoc
class __$$ProductDataImplCopyWithImpl<$Res>
    extends _$ProductDataCopyWithImpl<$Res, _$ProductDataImpl>
    implements _$$ProductDataImplCopyWith<$Res> {
  __$$ProductDataImplCopyWithImpl(
      _$ProductDataImpl _value, $Res Function(_$ProductDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? categoryId = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? width = freezed,
    Object? height = freezed,
    Object? length = freezed,
    Object? weight = freezed,
    Object? brandId = freezed,
    Object? materialId = freezed,
    Object? sku = freezed,
    Object? createdAt = freezed,
    Object? deletedAt = freezed,
    Object? updatedAt = freezed,
    Object? conditionId = null,
    Object? image = null,
    Object? userId = null,
    Object? categoryName = freezed,
    Object? conditionName = freezed,
    Object? conditionCode = freezed,
    Object? sellerFirstName = freezed,
    Object? sellerLastName = freezed,
    Object? sellerJoindate = freezed,
    Object? brandName = freezed,
    Object? materialName = freezed,
  }) {
    return _then(_$ProductDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
      width: freezed == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
      length: freezed == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      brandId: freezed == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as String?,
      materialId: freezed == materialId
          ? _value.materialId
          : materialId // ignore: cast_nullable_to_non_nullable
              as String?,
      sku: freezed == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      conditionId: null == conditionId
          ? _value.conditionId
          : conditionId // ignore: cast_nullable_to_non_nullable
              as String,
      image: null == image
          ? _value._image
          : image // ignore: cast_nullable_to_non_nullable
              as List<String?>,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      categoryName: freezed == categoryName
          ? _value.categoryName
          : categoryName // ignore: cast_nullable_to_non_nullable
              as String?,
      conditionName: freezed == conditionName
          ? _value.conditionName
          : conditionName // ignore: cast_nullable_to_non_nullable
              as String?,
      conditionCode: freezed == conditionCode
          ? _value.conditionCode
          : conditionCode // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerFirstName: freezed == sellerFirstName
          ? _value.sellerFirstName
          : sellerFirstName // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerLastName: freezed == sellerLastName
          ? _value.sellerLastName
          : sellerLastName // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerJoindate: freezed == sellerJoindate
          ? _value.sellerJoindate
          : sellerJoindate // ignore: cast_nullable_to_non_nullable
              as String?,
      brandName: freezed == brandName
          ? _value.brandName
          : brandName // ignore: cast_nullable_to_non_nullable
              as String?,
      materialName: freezed == materialName
          ? _value.materialName
          : materialName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 2)
class _$ProductDataImpl extends _ProductData {
  _$ProductDataImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) @JsonKey(name: 'category_id') required this.categoryId,
      @HiveField(2) required this.title,
      @HiveField(3) required this.description,
      @HiveField(4) required this.price,
      @HiveField(5) @JsonKey(name: 'width') required this.width,
      @HiveField(6) @JsonKey(name: 'height') required this.height,
      @HiveField(7) @JsonKey(name: 'length') required this.length,
      @HiveField(8) @JsonKey(name: 'weight') required this.weight,
      @HiveField(9) @JsonKey(name: 'brand_id') required this.brandId,
      @HiveField(10) @JsonKey(name: 'material_id') required this.materialId,
      @HiveField(12) required this.sku,
      @HiveField(13) @JsonKey(name: 'created_at') required this.createdAt,
      @HiveField(14) @JsonKey(name: 'deleted_at') required this.deletedAt,
      @HiveField(15) @JsonKey(name: 'updated_at') required this.updatedAt,
      @HiveField(16) @JsonKey(name: 'condition_id') required this.conditionId,
      @HiveField(17) @JsonKey(name: 'image') required final List<String?> image,
      @HiveField(18) @JsonKey(name: 'user_id') required this.userId,
      @HiveField(19) @JsonKey(name: 'category_name') required this.categoryName,
      @HiveField(20)
      @JsonKey(name: 'condition_name')
      required this.conditionName,
      @HiveField(21)
      @JsonKey(name: 'condition_code')
      required this.conditionCode,
      @HiveField(22)
      @JsonKey(name: 'seller_firstname')
      required this.sellerFirstName,
      @HiveField(23)
      @JsonKey(name: 'seller_lastname')
      required this.sellerLastName,
      @HiveField(24)
      @JsonKey(name: 'seller_joindate')
      required this.sellerJoindate,
      @HiveField(25) @JsonKey(name: 'brand_name') required this.brandName,
      @HiveField(26)
      @JsonKey(name: 'material_name')
      required this.materialName})
      : _image = image,
        super._();

  factory _$ProductDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductDataImplFromJson(json);

  @override
  @HiveField(0)
  final String id;
  @override
  @HiveField(1)
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  @HiveField(2)
  final String title;
  @override
  @HiveField(3)
  final String description;
  @override
  @HiveField(4)
  final String price;
  @override
  @HiveField(5)
  @JsonKey(name: 'width')
  final String? width;
  @override
  @HiveField(6)
  @JsonKey(name: 'height')
  final String? height;
  @override
  @HiveField(7)
  @JsonKey(name: 'length')
  final String? length;
  @override
  @HiveField(8)
  @JsonKey(name: 'weight')
  final String? weight;
  @override
  @HiveField(9)
  @JsonKey(name: 'brand_id')
  final String? brandId;
  @override
  @HiveField(10)
  @JsonKey(name: 'material_id')
  final String? materialId;
  @override
  @HiveField(12)
  final int? sku;
  @override
  @HiveField(13)
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @HiveField(14)
  @JsonKey(name: 'deleted_at')
  final String? deletedAt;
  @override
  @HiveField(15)
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @HiveField(16)
  @JsonKey(name: 'condition_id')
  final String conditionId;
  final List<String?> _image;
  @override
  @HiveField(17)
  @JsonKey(name: 'image')
  List<String?> get image {
    if (_image is EqualUnmodifiableListView) return _image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_image);
  }

  @override
  @HiveField(18)
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @HiveField(19)
  @JsonKey(name: 'category_name')
  final String? categoryName;
  @override
  @HiveField(20)
  @JsonKey(name: 'condition_name')
  final String? conditionName;
  @override
  @HiveField(21)
  @JsonKey(name: 'condition_code')
  final String? conditionCode;
  @override
  @HiveField(22)
  @JsonKey(name: 'seller_firstname')
  final String? sellerFirstName;
  @override
  @HiveField(23)
  @JsonKey(name: 'seller_lastname')
  final String? sellerLastName;
  @override
  @HiveField(24)
  @JsonKey(name: 'seller_joindate')
  final String? sellerJoindate;
  @override
  @HiveField(25)
  @JsonKey(name: 'brand_name')
  final String? brandName;
  @override
  @HiveField(26)
  @JsonKey(name: 'material_name')
  final String? materialName;

  @override
  String toString() {
    return 'ProductData(id: $id, categoryId: $categoryId, title: $title, description: $description, price: $price, width: $width, height: $height, length: $length, weight: $weight, brandId: $brandId, materialId: $materialId, sku: $sku, createdAt: $createdAt, deletedAt: $deletedAt, updatedAt: $updatedAt, conditionId: $conditionId, image: $image, userId: $userId, categoryName: $categoryName, conditionName: $conditionName, conditionCode: $conditionCode, sellerFirstName: $sellerFirstName, sellerLastName: $sellerLastName, sellerJoindate: $sellerJoindate, brandName: $brandName, materialName: $materialName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.length, length) || other.length == length) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.materialId, materialId) ||
                other.materialId == materialId) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.conditionId, conditionId) ||
                other.conditionId == conditionId) &&
            const DeepCollectionEquality().equals(other._image, _image) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.conditionName, conditionName) ||
                other.conditionName == conditionName) &&
            (identical(other.conditionCode, conditionCode) ||
                other.conditionCode == conditionCode) &&
            (identical(other.sellerFirstName, sellerFirstName) ||
                other.sellerFirstName == sellerFirstName) &&
            (identical(other.sellerLastName, sellerLastName) ||
                other.sellerLastName == sellerLastName) &&
            (identical(other.sellerJoindate, sellerJoindate) ||
                other.sellerJoindate == sellerJoindate) &&
            (identical(other.brandName, brandName) ||
                other.brandName == brandName) &&
            (identical(other.materialName, materialName) ||
                other.materialName == materialName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        categoryId,
        title,
        description,
        price,
        width,
        height,
        length,
        weight,
        brandId,
        materialId,
        sku,
        createdAt,
        deletedAt,
        updatedAt,
        conditionId,
        const DeepCollectionEquality().hash(_image),
        userId,
        categoryName,
        conditionName,
        conditionCode,
        sellerFirstName,
        sellerLastName,
        sellerJoindate,
        brandName,
        materialName
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductDataImplCopyWith<_$ProductDataImpl> get copyWith =>
      __$$ProductDataImplCopyWithImpl<_$ProductDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductDataImplToJson(
      this,
    );
  }
}

abstract class _ProductData extends ProductData {
  factory _ProductData(
      {@HiveField(0) required final String id,
      @HiveField(1)
      @JsonKey(name: 'category_id')
      required final String categoryId,
      @HiveField(2) required final String title,
      @HiveField(3) required final String description,
      @HiveField(4) required final String price,
      @HiveField(5) @JsonKey(name: 'width') required final String? width,
      @HiveField(6) @JsonKey(name: 'height') required final String? height,
      @HiveField(7) @JsonKey(name: 'length') required final String? length,
      @HiveField(8) @JsonKey(name: 'weight') required final String? weight,
      @HiveField(9) @JsonKey(name: 'brand_id') required final String? brandId,
      @HiveField(10)
      @JsonKey(name: 'material_id')
      required final String? materialId,
      @HiveField(12) required final int? sku,
      @HiveField(13)
      @JsonKey(name: 'created_at')
      required final String? createdAt,
      @HiveField(14)
      @JsonKey(name: 'deleted_at')
      required final String? deletedAt,
      @HiveField(15)
      @JsonKey(name: 'updated_at')
      required final String? updatedAt,
      @HiveField(16)
      @JsonKey(name: 'condition_id')
      required final String conditionId,
      @HiveField(17) @JsonKey(name: 'image') required final List<String?> image,
      @HiveField(18) @JsonKey(name: 'user_id') required final String userId,
      @HiveField(19)
      @JsonKey(name: 'category_name')
      required final String? categoryName,
      @HiveField(20)
      @JsonKey(name: 'condition_name')
      required final String? conditionName,
      @HiveField(21)
      @JsonKey(name: 'condition_code')
      required final String? conditionCode,
      @HiveField(22)
      @JsonKey(name: 'seller_firstname')
      required final String? sellerFirstName,
      @HiveField(23)
      @JsonKey(name: 'seller_lastname')
      required final String? sellerLastName,
      @HiveField(24)
      @JsonKey(name: 'seller_joindate')
      required final String? sellerJoindate,
      @HiveField(25)
      @JsonKey(name: 'brand_name')
      required final String? brandName,
      @HiveField(26)
      @JsonKey(name: 'material_name')
      required final String? materialName}) = _$ProductDataImpl;
  _ProductData._() : super._();

  factory _ProductData.fromJson(Map<String, dynamic> json) =
      _$ProductDataImpl.fromJson;

  @override
  @HiveField(0)
  String get id;
  @override
  @HiveField(1)
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  @HiveField(2)
  String get title;
  @override
  @HiveField(3)
  String get description;
  @override
  @HiveField(4)
  String get price;
  @override
  @HiveField(5)
  @JsonKey(name: 'width')
  String? get width;
  @override
  @HiveField(6)
  @JsonKey(name: 'height')
  String? get height;
  @override
  @HiveField(7)
  @JsonKey(name: 'length')
  String? get length;
  @override
  @HiveField(8)
  @JsonKey(name: 'weight')
  String? get weight;
  @override
  @HiveField(9)
  @JsonKey(name: 'brand_id')
  String? get brandId;
  @override
  @HiveField(10)
  @JsonKey(name: 'material_id')
  String? get materialId;
  @override
  @HiveField(12)
  int? get sku;
  @override
  @HiveField(13)
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @HiveField(14)
  @JsonKey(name: 'deleted_at')
  String? get deletedAt;
  @override
  @HiveField(15)
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @override
  @HiveField(16)
  @JsonKey(name: 'condition_id')
  String get conditionId;
  @override
  @HiveField(17)
  @JsonKey(name: 'image')
  List<String?> get image;
  @override
  @HiveField(18)
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @HiveField(19)
  @JsonKey(name: 'category_name')
  String? get categoryName;
  @override
  @HiveField(20)
  @JsonKey(name: 'condition_name')
  String? get conditionName;
  @override
  @HiveField(21)
  @JsonKey(name: 'condition_code')
  String? get conditionCode;
  @override
  @HiveField(22)
  @JsonKey(name: 'seller_firstname')
  String? get sellerFirstName;
  @override
  @HiveField(23)
  @JsonKey(name: 'seller_lastname')
  String? get sellerLastName;
  @override
  @HiveField(24)
  @JsonKey(name: 'seller_joindate')
  String? get sellerJoindate;
  @override
  @HiveField(25)
  @JsonKey(name: 'brand_name')
  String? get brandName;
  @override
  @HiveField(26)
  @JsonKey(name: 'material_name')
  String? get materialName;
  @override
  @JsonKey(ignore: true)
  _$$ProductDataImplCopyWith<_$ProductDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
