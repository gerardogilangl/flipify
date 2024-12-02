// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WishlistModels _$WishlistModelsFromJson(Map<String, dynamic> json) {
  return _WishlistModels.fromJson(json);
}

/// @nodoc
mixin _$WishlistModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<WishlistData> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WishlistModelsCopyWith<WishlistModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WishlistModelsCopyWith<$Res> {
  factory $WishlistModelsCopyWith(
          WishlistModels value, $Res Function(WishlistModels) then) =
      _$WishlistModelsCopyWithImpl<$Res, WishlistModels>;
  @useResult
  $Res call({bool status, String message, List<WishlistData> result});
}

/// @nodoc
class _$WishlistModelsCopyWithImpl<$Res, $Val extends WishlistModels>
    implements $WishlistModelsCopyWith<$Res> {
  _$WishlistModelsCopyWithImpl(this._value, this._then);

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
              as List<WishlistData>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WishlistModelsImplCopyWith<$Res>
    implements $WishlistModelsCopyWith<$Res> {
  factory _$$WishlistModelsImplCopyWith(_$WishlistModelsImpl value,
          $Res Function(_$WishlistModelsImpl) then) =
      __$$WishlistModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<WishlistData> result});
}

/// @nodoc
class __$$WishlistModelsImplCopyWithImpl<$Res>
    extends _$WishlistModelsCopyWithImpl<$Res, _$WishlistModelsImpl>
    implements _$$WishlistModelsImplCopyWith<$Res> {
  __$$WishlistModelsImplCopyWithImpl(
      _$WishlistModelsImpl _value, $Res Function(_$WishlistModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$WishlistModelsImpl(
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
              as List<WishlistData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WishlistModelsImpl implements _WishlistModels {
  _$WishlistModelsImpl(
      {required this.status,
      required this.message,
      required final List<WishlistData> result})
      : _result = result;

  factory _$WishlistModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<WishlistData> _result;
  @override
  List<WishlistData> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'WishlistModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistModelsImpl &&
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
  _$$WishlistModelsImplCopyWith<_$WishlistModelsImpl> get copyWith =>
      __$$WishlistModelsImplCopyWithImpl<_$WishlistModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WishlistModelsImplToJson(
      this,
    );
  }
}

abstract class _WishlistModels implements WishlistModels {
  factory _WishlistModels(
      {required final bool status,
      required final String message,
      required final List<WishlistData> result}) = _$WishlistModelsImpl;

  factory _WishlistModels.fromJson(Map<String, dynamic> json) =
      _$WishlistModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<WishlistData> get result;
  @override
  @JsonKey(ignore: true)
  _$$WishlistModelsImplCopyWith<_$WishlistModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WishlistData _$WishlistDataFromJson(Map<String, dynamic> json) {
  return _WishlistData.fromJson(json);
}

/// @nodoc
mixin _$WishlistData {
  WishlistElement get data => throw _privateConstructorUsedError;
  WishlistProduct get product => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WishlistDataCopyWith<WishlistData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WishlistDataCopyWith<$Res> {
  factory $WishlistDataCopyWith(
          WishlistData value, $Res Function(WishlistData) then) =
      _$WishlistDataCopyWithImpl<$Res, WishlistData>;
  @useResult
  $Res call({WishlistElement data, WishlistProduct product});

  $WishlistElementCopyWith<$Res> get data;
  $WishlistProductCopyWith<$Res> get product;
}

/// @nodoc
class _$WishlistDataCopyWithImpl<$Res, $Val extends WishlistData>
    implements $WishlistDataCopyWith<$Res> {
  _$WishlistDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? product = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as WishlistElement,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as WishlistProduct,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $WishlistElementCopyWith<$Res> get data {
    return $WishlistElementCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $WishlistProductCopyWith<$Res> get product {
    return $WishlistProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WishlistDataImplCopyWith<$Res>
    implements $WishlistDataCopyWith<$Res> {
  factory _$$WishlistDataImplCopyWith(
          _$WishlistDataImpl value, $Res Function(_$WishlistDataImpl) then) =
      __$$WishlistDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({WishlistElement data, WishlistProduct product});

  @override
  $WishlistElementCopyWith<$Res> get data;
  @override
  $WishlistProductCopyWith<$Res> get product;
}

/// @nodoc
class __$$WishlistDataImplCopyWithImpl<$Res>
    extends _$WishlistDataCopyWithImpl<$Res, _$WishlistDataImpl>
    implements _$$WishlistDataImplCopyWith<$Res> {
  __$$WishlistDataImplCopyWithImpl(
      _$WishlistDataImpl _value, $Res Function(_$WishlistDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? product = null,
  }) {
    return _then(_$WishlistDataImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as WishlistElement,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as WishlistProduct,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WishlistDataImpl implements _WishlistData {
  _$WishlistDataImpl({required this.data, required this.product});

  factory _$WishlistDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistDataImplFromJson(json);

  @override
  final WishlistElement data;
  @override
  final WishlistProduct product;

  @override
  String toString() {
    return 'WishlistData(data: $data, product: $product)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistDataImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.product, product) || other.product == product));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data, product);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WishlistDataImplCopyWith<_$WishlistDataImpl> get copyWith =>
      __$$WishlistDataImplCopyWithImpl<_$WishlistDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WishlistDataImplToJson(
      this,
    );
  }
}

abstract class _WishlistData implements WishlistData {
  factory _WishlistData(
      {required final WishlistElement data,
      required final WishlistProduct product}) = _$WishlistDataImpl;

  factory _WishlistData.fromJson(Map<String, dynamic> json) =
      _$WishlistDataImpl.fromJson;

  @override
  WishlistElement get data;
  @override
  WishlistProduct get product;
  @override
  @JsonKey(ignore: true)
  _$$WishlistDataImplCopyWith<_$WishlistDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WishlistElement _$WishlistElementFromJson(Map<String, dynamic> json) {
  return _WishlistElement.fromJson(json);
}

/// @nodoc
mixin _$WishlistElement {
  String get id => throw _privateConstructorUsedError;
  String get product_id => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;
  String? get deleted_at => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WishlistElementCopyWith<WishlistElement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WishlistElementCopyWith<$Res> {
  factory $WishlistElementCopyWith(
          WishlistElement value, $Res Function(WishlistElement) then) =
      _$WishlistElementCopyWithImpl<$Res, WishlistElement>;
  @useResult
  $Res call(
      {String id,
      String product_id,
      String user_id,
      String created_at,
      String? updated_at,
      String? deleted_at});
}

/// @nodoc
class _$WishlistElementCopyWithImpl<$Res, $Val extends WishlistElement>
    implements $WishlistElementCopyWith<$Res> {
  _$WishlistElementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product_id = null,
    Object? user_id = null,
    Object? created_at = null,
    Object? updated_at = freezed,
    Object? deleted_at = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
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
abstract class _$$WishlistElementImplCopyWith<$Res>
    implements $WishlistElementCopyWith<$Res> {
  factory _$$WishlistElementImplCopyWith(_$WishlistElementImpl value,
          $Res Function(_$WishlistElementImpl) then) =
      __$$WishlistElementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String product_id,
      String user_id,
      String created_at,
      String? updated_at,
      String? deleted_at});
}

/// @nodoc
class __$$WishlistElementImplCopyWithImpl<$Res>
    extends _$WishlistElementCopyWithImpl<$Res, _$WishlistElementImpl>
    implements _$$WishlistElementImplCopyWith<$Res> {
  __$$WishlistElementImplCopyWithImpl(
      _$WishlistElementImpl _value, $Res Function(_$WishlistElementImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product_id = null,
    Object? user_id = null,
    Object? created_at = null,
    Object? updated_at = freezed,
    Object? deleted_at = freezed,
  }) {
    return _then(_$WishlistElementImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$WishlistElementImpl implements _WishlistElement {
  _$WishlistElementImpl(
      {required this.id,
      required this.product_id,
      required this.user_id,
      required this.created_at,
      required this.updated_at,
      required this.deleted_at});

  factory _$WishlistElementImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistElementImplFromJson(json);

  @override
  final String id;
  @override
  final String product_id;
  @override
  final String user_id;
  @override
  final String created_at;
  @override
  final String? updated_at;
  @override
  final String? deleted_at;

  @override
  String toString() {
    return 'WishlistElement(id: $id, product_id: $product_id, user_id: $user_id, created_at: $created_at, updated_at: $updated_at, deleted_at: $deleted_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistElementImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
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
      runtimeType, id, product_id, user_id, created_at, updated_at, deleted_at);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WishlistElementImplCopyWith<_$WishlistElementImpl> get copyWith =>
      __$$WishlistElementImplCopyWithImpl<_$WishlistElementImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WishlistElementImplToJson(
      this,
    );
  }
}

abstract class _WishlistElement implements WishlistElement {
  factory _WishlistElement(
      {required final String id,
      required final String product_id,
      required final String user_id,
      required final String created_at,
      required final String? updated_at,
      required final String? deleted_at}) = _$WishlistElementImpl;

  factory _WishlistElement.fromJson(Map<String, dynamic> json) =
      _$WishlistElementImpl.fromJson;

  @override
  String get id;
  @override
  String get product_id;
  @override
  String get user_id;
  @override
  String get created_at;
  @override
  String? get updated_at;
  @override
  String? get deleted_at;
  @override
  @JsonKey(ignore: true)
  _$$WishlistElementImplCopyWith<_$WishlistElementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WishlistProduct _$WishlistProductFromJson(Map<String, dynamic> json) {
  return _WishlistProduct.fromJson(json);
}

/// @nodoc
mixin _$WishlistProduct {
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
  @JsonKey(name: 'image')
  List<String?> get image => throw _privateConstructorUsedError;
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
  $WishlistProductCopyWith<WishlistProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WishlistProductCopyWith<$Res> {
  factory $WishlistProductCopyWith(
          WishlistProduct value, $Res Function(WishlistProduct) then) =
      _$WishlistProductCopyWithImpl<$Res, WishlistProduct>;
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
      @JsonKey(name: 'image') List<String?> image,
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
class _$WishlistProductCopyWithImpl<$Res, $Val extends WishlistProduct>
    implements $WishlistProductCopyWith<$Res> {
  _$WishlistProductCopyWithImpl(this._value, this._then);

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
abstract class _$$WishlistProductImplCopyWith<$Res>
    implements $WishlistProductCopyWith<$Res> {
  factory _$$WishlistProductImplCopyWith(_$WishlistProductImpl value,
          $Res Function(_$WishlistProductImpl) then) =
      __$$WishlistProductImplCopyWithImpl<$Res>;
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
      @JsonKey(name: 'image') List<String?> image,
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
class __$$WishlistProductImplCopyWithImpl<$Res>
    extends _$WishlistProductCopyWithImpl<$Res, _$WishlistProductImpl>
    implements _$$WishlistProductImplCopyWith<$Res> {
  __$$WishlistProductImplCopyWithImpl(
      _$WishlistProductImpl _value, $Res Function(_$WishlistProductImpl) _then)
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
    return _then(_$WishlistProductImpl(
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
class _$WishlistProductImpl implements _WishlistProduct {
  _$WishlistProductImpl(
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
      @JsonKey(name: 'image') required final List<String?> image,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'category_name') required this.categoryName,
      @JsonKey(name: 'condition_name') required this.conditionName,
      @JsonKey(name: 'condition_code') required this.conditionCode,
      @JsonKey(name: 'seller_firstname') required this.sellerFirstName,
      @JsonKey(name: 'seller_lastname') required this.sellerLastName,
      @JsonKey(name: 'seller_joindate') required this.sellerJoindate,
      @JsonKey(name: 'brand_name') required this.brandName,
      @JsonKey(name: 'material_name') required this.materialName})
      : _image = image;

  factory _$WishlistProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistProductImplFromJson(json);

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
  final List<String?> _image;
  @override
  @JsonKey(name: 'image')
  List<String?> get image {
    if (_image is EqualUnmodifiableListView) return _image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_image);
  }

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
    return 'WishlistProduct(id: $id, categoryId: $categoryId, title: $title, description: $description, price: $price, width: $width, height: $height, length: $length, weight: $weight, brandId: $brandId, materialId: $materialId, sku: $sku, createdAt: $createdAt, deletedAt: $deletedAt, updatedAt: $updatedAt, conditionId: $conditionId, image: $image, userId: $userId, categoryName: $categoryName, conditionName: $conditionName, conditionCode: $conditionCode, sellerFirstName: $sellerFirstName, sellerLastName: $sellerLastName, sellerJoindate: $sellerJoindate, brandName: $brandName, materialName: $materialName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistProductImpl &&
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
  _$$WishlistProductImplCopyWith<_$WishlistProductImpl> get copyWith =>
      __$$WishlistProductImplCopyWithImpl<_$WishlistProductImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WishlistProductImplToJson(
      this,
    );
  }
}

abstract class _WishlistProduct implements WishlistProduct {
  factory _WishlistProduct(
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
      @JsonKey(name: 'image') required final List<String?> image,
      @JsonKey(name: 'user_id') required final String userId,
      @JsonKey(name: 'category_name') required final String? categoryName,
      @JsonKey(name: 'condition_name') required final String? conditionName,
      @JsonKey(name: 'condition_code') required final String? conditionCode,
      @JsonKey(name: 'seller_firstname') required final String? sellerFirstName,
      @JsonKey(name: 'seller_lastname') required final String? sellerLastName,
      @JsonKey(name: 'seller_joindate') required final String? sellerJoindate,
      @JsonKey(name: 'brand_name') required final String? brandName,
      @JsonKey(name: 'material_name')
      required final String? materialName}) = _$WishlistProductImpl;

  factory _WishlistProduct.fromJson(Map<String, dynamic> json) =
      _$WishlistProductImpl.fromJson;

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
  @JsonKey(name: 'image')
  List<String?> get image;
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
  _$$WishlistProductImplCopyWith<_$WishlistProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
