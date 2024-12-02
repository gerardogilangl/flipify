// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductDetailModels _$ProductDetailModelsFromJson(Map<String, dynamic> json) {
  return _ProductDetailModels.fromJson(json);
}

/// @nodoc
mixin _$ProductDetailModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  ProductDetailResult get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductDetailModelsCopyWith<ProductDetailModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductDetailModelsCopyWith<$Res> {
  factory $ProductDetailModelsCopyWith(
          ProductDetailModels value, $Res Function(ProductDetailModels) then) =
      _$ProductDetailModelsCopyWithImpl<$Res, ProductDetailModels>;
  @useResult
  $Res call({bool status, String message, ProductDetailResult result});

  $ProductDetailResultCopyWith<$Res> get result;
}

/// @nodoc
class _$ProductDetailModelsCopyWithImpl<$Res, $Val extends ProductDetailModels>
    implements $ProductDetailModelsCopyWith<$Res> {
  _$ProductDetailModelsCopyWithImpl(this._value, this._then);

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
              as ProductDetailResult,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductDetailResultCopyWith<$Res> get result {
    return $ProductDetailResultCopyWith<$Res>(_value.result, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductDetailModelsImplCopyWith<$Res>
    implements $ProductDetailModelsCopyWith<$Res> {
  factory _$$ProductDetailModelsImplCopyWith(_$ProductDetailModelsImpl value,
          $Res Function(_$ProductDetailModelsImpl) then) =
      __$$ProductDetailModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, ProductDetailResult result});

  @override
  $ProductDetailResultCopyWith<$Res> get result;
}

/// @nodoc
class __$$ProductDetailModelsImplCopyWithImpl<$Res>
    extends _$ProductDetailModelsCopyWithImpl<$Res, _$ProductDetailModelsImpl>
    implements _$$ProductDetailModelsImplCopyWith<$Res> {
  __$$ProductDetailModelsImplCopyWithImpl(_$ProductDetailModelsImpl _value,
      $Res Function(_$ProductDetailModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$ProductDetailModelsImpl(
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
              as ProductDetailResult,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductDetailModelsImpl extends _ProductDetailModels {
  _$ProductDetailModelsImpl(
      {required this.status, required this.message, required this.result})
      : super._();

  factory _$ProductDetailModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductDetailModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  @override
  final ProductDetailResult result;

  @override
  String toString() {
    return 'ProductDetailModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailModelsImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.result, result) || other.result == result));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, result);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductDetailModelsImplCopyWith<_$ProductDetailModelsImpl> get copyWith =>
      __$$ProductDetailModelsImplCopyWithImpl<_$ProductDetailModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductDetailModelsImplToJson(
      this,
    );
  }
}

abstract class _ProductDetailModels extends ProductDetailModels {
  factory _ProductDetailModels(
      {required final bool status,
      required final String message,
      required final ProductDetailResult result}) = _$ProductDetailModelsImpl;
  _ProductDetailModels._() : super._();

  factory _ProductDetailModels.fromJson(Map<String, dynamic> json) =
      _$ProductDetailModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  ProductDetailResult get result;
  @override
  @JsonKey(ignore: true)
  _$$ProductDetailModelsImplCopyWith<_$ProductDetailModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductDetailResult _$ProductDetailResultFromJson(Map<String, dynamic> json) {
  return _ProductDetailResult.fromJson(json);
}

/// @nodoc
mixin _$ProductDetailResult {
  ProductDetailData get product => throw _privateConstructorUsedError;
  List<ProductImage> get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'offering_value')
  int? get offeringValue => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductDetailResultCopyWith<ProductDetailResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductDetailResultCopyWith<$Res> {
  factory $ProductDetailResultCopyWith(
          ProductDetailResult value, $Res Function(ProductDetailResult) then) =
      _$ProductDetailResultCopyWithImpl<$Res, ProductDetailResult>;
  @useResult
  $Res call(
      {ProductDetailData product,
      List<ProductImage> image,
      @JsonKey(name: 'offering_value') int? offeringValue});

  $ProductDetailDataCopyWith<$Res> get product;
}

/// @nodoc
class _$ProductDetailResultCopyWithImpl<$Res, $Val extends ProductDetailResult>
    implements $ProductDetailResultCopyWith<$Res> {
  _$ProductDetailResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? image = null,
    Object? offeringValue = freezed,
  }) {
    return _then(_value.copyWith(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductDetailData,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      offeringValue: freezed == offeringValue
          ? _value.offeringValue
          : offeringValue // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductDetailDataCopyWith<$Res> get product {
    return $ProductDetailDataCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductDetailResultImplCopyWith<$Res>
    implements $ProductDetailResultCopyWith<$Res> {
  factory _$$ProductDetailResultImplCopyWith(_$ProductDetailResultImpl value,
          $Res Function(_$ProductDetailResultImpl) then) =
      __$$ProductDetailResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ProductDetailData product,
      List<ProductImage> image,
      @JsonKey(name: 'offering_value') int? offeringValue});

  @override
  $ProductDetailDataCopyWith<$Res> get product;
}

/// @nodoc
class __$$ProductDetailResultImplCopyWithImpl<$Res>
    extends _$ProductDetailResultCopyWithImpl<$Res, _$ProductDetailResultImpl>
    implements _$$ProductDetailResultImplCopyWith<$Res> {
  __$$ProductDetailResultImplCopyWithImpl(_$ProductDetailResultImpl _value,
      $Res Function(_$ProductDetailResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
    Object? image = null,
    Object? offeringValue = freezed,
  }) {
    return _then(_$ProductDetailResultImpl(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductDetailData,
      image: null == image
          ? _value._image
          : image // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      offeringValue: freezed == offeringValue
          ? _value.offeringValue
          : offeringValue // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductDetailResultImpl extends _ProductDetailResult {
  _$ProductDetailResultImpl(
      {required this.product,
      required final List<ProductImage> image,
      @JsonKey(name: 'offering_value') required this.offeringValue})
      : _image = image,
        super._();

  factory _$ProductDetailResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductDetailResultImplFromJson(json);

  @override
  final ProductDetailData product;
  final List<ProductImage> _image;
  @override
  List<ProductImage> get image {
    if (_image is EqualUnmodifiableListView) return _image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_image);
  }

  @override
  @JsonKey(name: 'offering_value')
  final int? offeringValue;

  @override
  String toString() {
    return 'ProductDetailResult(product: $product, image: $image, offeringValue: $offeringValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailResultImpl &&
            (identical(other.product, product) || other.product == product) &&
            const DeepCollectionEquality().equals(other._image, _image) &&
            (identical(other.offeringValue, offeringValue) ||
                other.offeringValue == offeringValue));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, product,
      const DeepCollectionEquality().hash(_image), offeringValue);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductDetailResultImplCopyWith<_$ProductDetailResultImpl> get copyWith =>
      __$$ProductDetailResultImplCopyWithImpl<_$ProductDetailResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductDetailResultImplToJson(
      this,
    );
  }
}

abstract class _ProductDetailResult extends ProductDetailResult {
  factory _ProductDetailResult(
          {required final ProductDetailData product,
          required final List<ProductImage> image,
          @JsonKey(name: 'offering_value') required final int? offeringValue}) =
      _$ProductDetailResultImpl;
  _ProductDetailResult._() : super._();

  factory _ProductDetailResult.fromJson(Map<String, dynamic> json) =
      _$ProductDetailResultImpl.fromJson;

  @override
  ProductDetailData get product;
  @override
  List<ProductImage> get image;
  @override
  @JsonKey(name: 'offering_value')
  int? get offeringValue;
  @override
  @JsonKey(ignore: true)
  _$$ProductDetailResultImplCopyWith<_$ProductDetailResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductImage _$ProductImageFromJson(Map<String, dynamic> json) {
  return _ProductImage.fromJson(json);
}

/// @nodoc
mixin _$ProductImage {
  String get id => throw _privateConstructorUsedError;
  String get asset => throw _privateConstructorUsedError;
  String get product_id => throw _privateConstructorUsedError;
  String? get created_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductImageCopyWith<ProductImage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductImageCopyWith<$Res> {
  factory $ProductImageCopyWith(
          ProductImage value, $Res Function(ProductImage) then) =
      _$ProductImageCopyWithImpl<$Res, ProductImage>;
  @useResult
  $Res call({String id, String asset, String product_id, String? created_at});
}

/// @nodoc
class _$ProductImageCopyWithImpl<$Res, $Val extends ProductImage>
    implements $ProductImageCopyWith<$Res> {
  _$ProductImageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? asset = null,
    Object? product_id = null,
    Object? created_at = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      asset: null == asset
          ? _value.asset
          : asset // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: freezed == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductImageImplCopyWith<$Res>
    implements $ProductImageCopyWith<$Res> {
  factory _$$ProductImageImplCopyWith(
          _$ProductImageImpl value, $Res Function(_$ProductImageImpl) then) =
      __$$ProductImageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String asset, String product_id, String? created_at});
}

/// @nodoc
class __$$ProductImageImplCopyWithImpl<$Res>
    extends _$ProductImageCopyWithImpl<$Res, _$ProductImageImpl>
    implements _$$ProductImageImplCopyWith<$Res> {
  __$$ProductImageImplCopyWithImpl(
      _$ProductImageImpl _value, $Res Function(_$ProductImageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? asset = null,
    Object? product_id = null,
    Object? created_at = freezed,
  }) {
    return _then(_$ProductImageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      asset: null == asset
          ? _value.asset
          : asset // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: freezed == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductImageImpl extends _ProductImage {
  _$ProductImageImpl(
      {required this.id,
      required this.asset,
      required this.product_id,
      required this.created_at})
      : super._();

  factory _$ProductImageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImageImplFromJson(json);

  @override
  final String id;
  @override
  final String asset;
  @override
  final String product_id;
  @override
  final String? created_at;

  @override
  String toString() {
    return 'ProductImage(id: $id, asset: $asset, product_id: $product_id, created_at: $created_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.asset, asset) || other.asset == asset) &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, asset, product_id, created_at);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductImageImplCopyWith<_$ProductImageImpl> get copyWith =>
      __$$ProductImageImplCopyWithImpl<_$ProductImageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductImageImplToJson(
      this,
    );
  }
}

abstract class _ProductImage extends ProductImage {
  factory _ProductImage(
      {required final String id,
      required final String asset,
      required final String product_id,
      required final String? created_at}) = _$ProductImageImpl;
  _ProductImage._() : super._();

  factory _ProductImage.fromJson(Map<String, dynamic> json) =
      _$ProductImageImpl.fromJson;

  @override
  String get id;
  @override
  String get asset;
  @override
  String get product_id;
  @override
  String? get created_at;
  @override
  @JsonKey(ignore: true)
  _$$ProductImageImplCopyWith<_$ProductImageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductDetailData _$ProductDetailDataFromJson(Map<String, dynamic> json) {
  return _ProductDetailData.fromJson(json);
}

/// @nodoc
mixin _$ProductDetailData {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  String get categoryId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'width')
  String? get width => throw _privateConstructorUsedError;
  @JsonKey(name: 'height')
  String? get height => throw _privateConstructorUsedError;
  @JsonKey(name: 'length')
  String? get length => throw _privateConstructorUsedError;
  @JsonKey(name: 'weight')
  String? get weight => throw _privateConstructorUsedError;
  @JsonKey(name: 'brand_id')
  String? get brandId => throw _privateConstructorUsedError;
  @JsonKey(name: 'material_id')
  String? get materialId => throw _privateConstructorUsedError;
  int? get sku => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted_at')
  String? get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'condition_id')
  String get conditionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_name')
  String? get categoryName => throw _privateConstructorUsedError;
  @JsonKey(name: 'condition_name')
  String? get conditionName => throw _privateConstructorUsedError;
  @JsonKey(name: 'condition_code')
  String? get conditionCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'seller_firstname')
  String? get sellerFirstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'seller_lastname')
  String? get sellerLastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'seller_joindate')
  String? get sellerJoindate => throw _privateConstructorUsedError;
  @JsonKey(name: 'brand_name')
  String? get brandName => throw _privateConstructorUsedError;
  @JsonKey(name: 'material_name')
  String? get materialName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductDetailDataCopyWith<ProductDetailData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductDetailDataCopyWith<$Res> {
  factory $ProductDetailDataCopyWith(
          ProductDetailData value, $Res Function(ProductDetailData) then) =
      _$ProductDetailDataCopyWithImpl<$Res, ProductDetailData>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'category_id') String categoryId,
      String title,
      String description,
      String price,
      @JsonKey(name: 'width') String? width,
      @JsonKey(name: 'height') String? height,
      @JsonKey(name: 'length') String? length,
      @JsonKey(name: 'weight') String? weight,
      @JsonKey(name: 'brand_id') String? brandId,
      @JsonKey(name: 'material_id') String? materialId,
      int? sku,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'deleted_at') String? deletedAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'condition_id') String conditionId,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'category_name') String? categoryName,
      @JsonKey(name: 'condition_name') String? conditionName,
      @JsonKey(name: 'condition_code') String? conditionCode,
      @JsonKey(name: 'seller_firstname') String? sellerFirstName,
      @JsonKey(name: 'seller_lastname') String? sellerLastName,
      @JsonKey(name: 'seller_joindate') String? sellerJoindate,
      @JsonKey(name: 'brand_name') String? brandName,
      @JsonKey(name: 'material_name') String? materialName});
}

/// @nodoc
class _$ProductDetailDataCopyWithImpl<$Res, $Val extends ProductDetailData>
    implements $ProductDetailDataCopyWith<$Res> {
  _$ProductDetailDataCopyWithImpl(this._value, this._then);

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
abstract class _$$ProductDetailDataImplCopyWith<$Res>
    implements $ProductDetailDataCopyWith<$Res> {
  factory _$$ProductDetailDataImplCopyWith(_$ProductDetailDataImpl value,
          $Res Function(_$ProductDetailDataImpl) then) =
      __$$ProductDetailDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'category_id') String categoryId,
      String title,
      String description,
      String price,
      @JsonKey(name: 'width') String? width,
      @JsonKey(name: 'height') String? height,
      @JsonKey(name: 'length') String? length,
      @JsonKey(name: 'weight') String? weight,
      @JsonKey(name: 'brand_id') String? brandId,
      @JsonKey(name: 'material_id') String? materialId,
      int? sku,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'deleted_at') String? deletedAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'condition_id') String conditionId,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'category_name') String? categoryName,
      @JsonKey(name: 'condition_name') String? conditionName,
      @JsonKey(name: 'condition_code') String? conditionCode,
      @JsonKey(name: 'seller_firstname') String? sellerFirstName,
      @JsonKey(name: 'seller_lastname') String? sellerLastName,
      @JsonKey(name: 'seller_joindate') String? sellerJoindate,
      @JsonKey(name: 'brand_name') String? brandName,
      @JsonKey(name: 'material_name') String? materialName});
}

/// @nodoc
class __$$ProductDetailDataImplCopyWithImpl<$Res>
    extends _$ProductDetailDataCopyWithImpl<$Res, _$ProductDetailDataImpl>
    implements _$$ProductDetailDataImplCopyWith<$Res> {
  __$$ProductDetailDataImplCopyWithImpl(_$ProductDetailDataImpl _value,
      $Res Function(_$ProductDetailDataImpl) _then)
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
    return _then(_$ProductDetailDataImpl(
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
class _$ProductDetailDataImpl extends _ProductDetailData {
  _$ProductDetailDataImpl(
      {required this.id,
      @JsonKey(name: 'category_id') required this.categoryId,
      required this.title,
      required this.description,
      required this.price,
      @JsonKey(name: 'width') required this.width,
      @JsonKey(name: 'height') required this.height,
      @JsonKey(name: 'length') required this.length,
      @JsonKey(name: 'weight') required this.weight,
      @JsonKey(name: 'brand_id') required this.brandId,
      @JsonKey(name: 'material_id') required this.materialId,
      required this.sku,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'deleted_at') required this.deletedAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'condition_id') required this.conditionId,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'category_name') required this.categoryName,
      @JsonKey(name: 'condition_name') required this.conditionName,
      @JsonKey(name: 'condition_code') required this.conditionCode,
      @JsonKey(name: 'seller_firstname') required this.sellerFirstName,
      @JsonKey(name: 'seller_lastname') required this.sellerLastName,
      @JsonKey(name: 'seller_joindate') required this.sellerJoindate,
      @JsonKey(name: 'brand_name') required this.brandName,
      @JsonKey(name: 'material_name') required this.materialName})
      : super._();

  factory _$ProductDetailDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductDetailDataImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'category_id')
  final String categoryId;
  @override
  final String title;
  @override
  final String description;
  @override
  final String price;
  @override
  @JsonKey(name: 'width')
  final String? width;
  @override
  @JsonKey(name: 'height')
  final String? height;
  @override
  @JsonKey(name: 'length')
  final String? length;
  @override
  @JsonKey(name: 'weight')
  final String? weight;
  @override
  @JsonKey(name: 'brand_id')
  final String? brandId;
  @override
  @JsonKey(name: 'material_id')
  final String? materialId;
  @override
  final int? sku;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'deleted_at')
  final String? deletedAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'condition_id')
  final String conditionId;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'category_name')
  final String? categoryName;
  @override
  @JsonKey(name: 'condition_name')
  final String? conditionName;
  @override
  @JsonKey(name: 'condition_code')
  final String? conditionCode;
  @override
  @JsonKey(name: 'seller_firstname')
  final String? sellerFirstName;
  @override
  @JsonKey(name: 'seller_lastname')
  final String? sellerLastName;
  @override
  @JsonKey(name: 'seller_joindate')
  final String? sellerJoindate;
  @override
  @JsonKey(name: 'brand_name')
  final String? brandName;
  @override
  @JsonKey(name: 'material_name')
  final String? materialName;

  @override
  String toString() {
    return 'ProductDetailData(id: $id, categoryId: $categoryId, title: $title, description: $description, price: $price, width: $width, height: $height, length: $length, weight: $weight, brandId: $brandId, materialId: $materialId, sku: $sku, createdAt: $createdAt, deletedAt: $deletedAt, updatedAt: $updatedAt, conditionId: $conditionId, userId: $userId, categoryName: $categoryName, conditionName: $conditionName, conditionCode: $conditionCode, sellerFirstName: $sellerFirstName, sellerLastName: $sellerLastName, sellerJoindate: $sellerJoindate, brandName: $brandName, materialName: $materialName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailDataImpl &&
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
  _$$ProductDetailDataImplCopyWith<_$ProductDetailDataImpl> get copyWith =>
      __$$ProductDetailDataImplCopyWithImpl<_$ProductDetailDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductDetailDataImplToJson(
      this,
    );
  }
}

abstract class _ProductDetailData extends ProductDetailData {
  factory _ProductDetailData(
      {required final String id,
      @JsonKey(name: 'category_id') required final String categoryId,
      required final String title,
      required final String description,
      required final String price,
      @JsonKey(name: 'width') required final String? width,
      @JsonKey(name: 'height') required final String? height,
      @JsonKey(name: 'length') required final String? length,
      @JsonKey(name: 'weight') required final String? weight,
      @JsonKey(name: 'brand_id') required final String? brandId,
      @JsonKey(name: 'material_id') required final String? materialId,
      required final int? sku,
      @JsonKey(name: 'created_at') required final String? createdAt,
      @JsonKey(name: 'deleted_at') required final String? deletedAt,
      @JsonKey(name: 'updated_at') required final String? updatedAt,
      @JsonKey(name: 'condition_id') required final String conditionId,
      @JsonKey(name: 'user_id') required final String userId,
      @JsonKey(name: 'category_name') required final String? categoryName,
      @JsonKey(name: 'condition_name') required final String? conditionName,
      @JsonKey(name: 'condition_code') required final String? conditionCode,
      @JsonKey(name: 'seller_firstname') required final String? sellerFirstName,
      @JsonKey(name: 'seller_lastname') required final String? sellerLastName,
      @JsonKey(name: 'seller_joindate') required final String? sellerJoindate,
      @JsonKey(name: 'brand_name') required final String? brandName,
      @JsonKey(name: 'material_name')
      required final String? materialName}) = _$ProductDetailDataImpl;
  _ProductDetailData._() : super._();

  factory _ProductDetailData.fromJson(Map<String, dynamic> json) =
      _$ProductDetailDataImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'category_id')
  String get categoryId;
  @override
  String get title;
  @override
  String get description;
  @override
  String get price;
  @override
  @JsonKey(name: 'width')
  String? get width;
  @override
  @JsonKey(name: 'height')
  String? get height;
  @override
  @JsonKey(name: 'length')
  String? get length;
  @override
  @JsonKey(name: 'weight')
  String? get weight;
  @override
  @JsonKey(name: 'brand_id')
  String? get brandId;
  @override
  @JsonKey(name: 'material_id')
  String? get materialId;
  @override
  int? get sku;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'deleted_at')
  String? get deletedAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @override
  @JsonKey(name: 'condition_id')
  String get conditionId;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'category_name')
  String? get categoryName;
  @override
  @JsonKey(name: 'condition_name')
  String? get conditionName;
  @override
  @JsonKey(name: 'condition_code')
  String? get conditionCode;
  @override
  @JsonKey(name: 'seller_firstname')
  String? get sellerFirstName;
  @override
  @JsonKey(name: 'seller_lastname')
  String? get sellerLastName;
  @override
  @JsonKey(name: 'seller_joindate')
  String? get sellerJoindate;
  @override
  @JsonKey(name: 'brand_name')
  String? get brandName;
  @override
  @JsonKey(name: 'material_name')
  String? get materialName;
  @override
  @JsonKey(ignore: true)
  _$$ProductDetailDataImplCopyWith<_$ProductDetailDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
