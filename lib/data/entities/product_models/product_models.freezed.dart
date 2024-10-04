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
  List<ProductData> get products => throw _privateConstructorUsedError;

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
  $Res call({@HiveField(0) List<ProductData> products});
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
    Object? products = null,
  }) {
    return _then(_value.copyWith(
      products: null == products
          ? _value.products
          : products // ignore: cast_nullable_to_non_nullable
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
  $Res call({@HiveField(0) List<ProductData> products});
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
    Object? products = null,
  }) {
    return _then(_$ProductModelsImpl(
      products: null == products
          ? _value._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<ProductData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 1)
class _$ProductModelsImpl extends _ProductModels {
  _$ProductModelsImpl({@HiveField(0) required final List<ProductData> products})
      : _products = products,
        super._();

  factory _$ProductModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductModelsImplFromJson(json);

  final List<ProductData> _products;
  @override
  @HiveField(0)
  List<ProductData> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  @override
  String toString() {
    return 'ProductModels(products: $products)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductModelsImpl &&
            const DeepCollectionEquality().equals(other._products, _products));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_products));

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
          {@HiveField(0) required final List<ProductData> products}) =
      _$ProductModelsImpl;
  _ProductModels._() : super._();

  factory _ProductModels.fromJson(Map<String, dynamic> json) =
      _$ProductModelsImpl.fromJson;

  @override
  @HiveField(0)
  List<ProductData> get products;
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
  int get id => throw _privateConstructorUsedError;
  @HiveField(1)
  @JsonKey(name: 'category_id')
  int? get categoryId => throw _privateConstructorUsedError;
  @HiveField(2)
  String get title => throw _privateConstructorUsedError;
  @HiveField(3)
  String get description => throw _privateConstructorUsedError;
  @HiveField(4)
  String get price => throw _privateConstructorUsedError;
  @HiveField(5)
  @JsonKey(name: 'dimension_width')
  num get dimensionWidth => throw _privateConstructorUsedError;
  @HiveField(6)
  @JsonKey(name: 'dimension_height')
  num get dimensionHeight => throw _privateConstructorUsedError;
  @HiveField(7)
  @JsonKey(name: 'dimension_length')
  num get dimensionLength => throw _privateConstructorUsedError;
  @HiveField(8)
  @JsonKey(name: 'dimension_weight')
  num get dimensionWeight => throw _privateConstructorUsedError;
  @HiveField(9)
  String get brand => throw _privateConstructorUsedError;
  @HiveField(10)
  String get material => throw _privateConstructorUsedError;
  @HiveField(11)
  int get stock => throw _privateConstructorUsedError;
  @HiveField(12)
  String get sku => throw _privateConstructorUsedError;
  @HiveField(13)
  List<String> get tags => throw _privateConstructorUsedError;
  @HiveField(14)
  String get condition => throw _privateConstructorUsedError;
  @HiveField(15)
  ProductSeller get seller => throw _privateConstructorUsedError;
  @HiveField(16)
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @HiveField(17)
  List<ProductImage> get images => throw _privateConstructorUsedError;
  @HiveField(18)
  @JsonKey(name: 'price_deal')
  String? get priceDeal => throw _privateConstructorUsedError;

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
      {@HiveField(0) int id,
      @HiveField(1) @JsonKey(name: 'category_id') int? categoryId,
      @HiveField(2) String title,
      @HiveField(3) String description,
      @HiveField(4) String price,
      @HiveField(5) @JsonKey(name: 'dimension_width') num dimensionWidth,
      @HiveField(6) @JsonKey(name: 'dimension_height') num dimensionHeight,
      @HiveField(7) @JsonKey(name: 'dimension_length') num dimensionLength,
      @HiveField(8) @JsonKey(name: 'dimension_weight') num dimensionWeight,
      @HiveField(9) String brand,
      @HiveField(10) String material,
      @HiveField(11) int stock,
      @HiveField(12) String sku,
      @HiveField(13) List<String> tags,
      @HiveField(14) String condition,
      @HiveField(15) ProductSeller seller,
      @HiveField(16) @JsonKey(name: 'created_at') String createdAt,
      @HiveField(17) List<ProductImage> images,
      @HiveField(18) @JsonKey(name: 'price_deal') String? priceDeal});

  $ProductSellerCopyWith<$Res> get seller;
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
    Object? categoryId = freezed,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? dimensionWidth = null,
    Object? dimensionHeight = null,
    Object? dimensionLength = null,
    Object? dimensionWeight = null,
    Object? brand = null,
    Object? material = null,
    Object? stock = null,
    Object? sku = null,
    Object? tags = null,
    Object? condition = null,
    Object? seller = null,
    Object? createdAt = null,
    Object? images = null,
    Object? priceDeal = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      dimensionWidth: null == dimensionWidth
          ? _value.dimensionWidth
          : dimensionWidth // ignore: cast_nullable_to_non_nullable
              as num,
      dimensionHeight: null == dimensionHeight
          ? _value.dimensionHeight
          : dimensionHeight // ignore: cast_nullable_to_non_nullable
              as num,
      dimensionLength: null == dimensionLength
          ? _value.dimensionLength
          : dimensionLength // ignore: cast_nullable_to_non_nullable
              as num,
      dimensionWeight: null == dimensionWeight
          ? _value.dimensionWeight
          : dimensionWeight // ignore: cast_nullable_to_non_nullable
              as num,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String,
      seller: null == seller
          ? _value.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as ProductSeller,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      priceDeal: freezed == priceDeal
          ? _value.priceDeal
          : priceDeal // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductSellerCopyWith<$Res> get seller {
    return $ProductSellerCopyWith<$Res>(_value.seller, (value) {
      return _then(_value.copyWith(seller: value) as $Val);
    });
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
      {@HiveField(0) int id,
      @HiveField(1) @JsonKey(name: 'category_id') int? categoryId,
      @HiveField(2) String title,
      @HiveField(3) String description,
      @HiveField(4) String price,
      @HiveField(5) @JsonKey(name: 'dimension_width') num dimensionWidth,
      @HiveField(6) @JsonKey(name: 'dimension_height') num dimensionHeight,
      @HiveField(7) @JsonKey(name: 'dimension_length') num dimensionLength,
      @HiveField(8) @JsonKey(name: 'dimension_weight') num dimensionWeight,
      @HiveField(9) String brand,
      @HiveField(10) String material,
      @HiveField(11) int stock,
      @HiveField(12) String sku,
      @HiveField(13) List<String> tags,
      @HiveField(14) String condition,
      @HiveField(15) ProductSeller seller,
      @HiveField(16) @JsonKey(name: 'created_at') String createdAt,
      @HiveField(17) List<ProductImage> images,
      @HiveField(18) @JsonKey(name: 'price_deal') String? priceDeal});

  @override
  $ProductSellerCopyWith<$Res> get seller;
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
    Object? categoryId = freezed,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? dimensionWidth = null,
    Object? dimensionHeight = null,
    Object? dimensionLength = null,
    Object? dimensionWeight = null,
    Object? brand = null,
    Object? material = null,
    Object? stock = null,
    Object? sku = null,
    Object? tags = null,
    Object? condition = null,
    Object? seller = null,
    Object? createdAt = null,
    Object? images = null,
    Object? priceDeal = freezed,
  }) {
    return _then(_$ProductDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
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
      dimensionWidth: null == dimensionWidth
          ? _value.dimensionWidth
          : dimensionWidth // ignore: cast_nullable_to_non_nullable
              as num,
      dimensionHeight: null == dimensionHeight
          ? _value.dimensionHeight
          : dimensionHeight // ignore: cast_nullable_to_non_nullable
              as num,
      dimensionLength: null == dimensionLength
          ? _value.dimensionLength
          : dimensionLength // ignore: cast_nullable_to_non_nullable
              as num,
      dimensionWeight: null == dimensionWeight
          ? _value.dimensionWeight
          : dimensionWeight // ignore: cast_nullable_to_non_nullable
              as num,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String,
      seller: null == seller
          ? _value.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as ProductSeller,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProductImage>,
      priceDeal: freezed == priceDeal
          ? _value.priceDeal
          : priceDeal // ignore: cast_nullable_to_non_nullable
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
      @HiveField(5)
      @JsonKey(name: 'dimension_width')
      required this.dimensionWidth,
      @HiveField(6)
      @JsonKey(name: 'dimension_height')
      required this.dimensionHeight,
      @HiveField(7)
      @JsonKey(name: 'dimension_length')
      required this.dimensionLength,
      @HiveField(8)
      @JsonKey(name: 'dimension_weight')
      required this.dimensionWeight,
      @HiveField(9) required this.brand,
      @HiveField(10) required this.material,
      @HiveField(11) required this.stock,
      @HiveField(12) required this.sku,
      @HiveField(13) required final List<String> tags,
      @HiveField(14) required this.condition,
      @HiveField(15) required this.seller,
      @HiveField(16) @JsonKey(name: 'created_at') required this.createdAt,
      @HiveField(17) required final List<ProductImage> images,
      @HiveField(18) @JsonKey(name: 'price_deal') required this.priceDeal})
      : _tags = tags,
        _images = images,
        super._();

  factory _$ProductDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductDataImplFromJson(json);

  @override
  @HiveField(0)
  final int id;
  @override
  @HiveField(1)
  @JsonKey(name: 'category_id')
  final int? categoryId;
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
  @JsonKey(name: 'dimension_width')
  final num dimensionWidth;
  @override
  @HiveField(6)
  @JsonKey(name: 'dimension_height')
  final num dimensionHeight;
  @override
  @HiveField(7)
  @JsonKey(name: 'dimension_length')
  final num dimensionLength;
  @override
  @HiveField(8)
  @JsonKey(name: 'dimension_weight')
  final num dimensionWeight;
  @override
  @HiveField(9)
  final String brand;
  @override
  @HiveField(10)
  final String material;
  @override
  @HiveField(11)
  final int stock;
  @override
  @HiveField(12)
  final String sku;
  final List<String> _tags;
  @override
  @HiveField(13)
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @HiveField(14)
  final String condition;
  @override
  @HiveField(15)
  final ProductSeller seller;
  @override
  @HiveField(16)
  @JsonKey(name: 'created_at')
  final String createdAt;
  final List<ProductImage> _images;
  @override
  @HiveField(17)
  List<ProductImage> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  @HiveField(18)
  @JsonKey(name: 'price_deal')
  final String? priceDeal;

  @override
  String toString() {
    return 'ProductData(id: $id, categoryId: $categoryId, title: $title, description: $description, price: $price, dimensionWidth: $dimensionWidth, dimensionHeight: $dimensionHeight, dimensionLength: $dimensionLength, dimensionWeight: $dimensionWeight, brand: $brand, material: $material, stock: $stock, sku: $sku, tags: $tags, condition: $condition, seller: $seller, createdAt: $createdAt, images: $images, priceDeal: $priceDeal)';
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
            (identical(other.dimensionWidth, dimensionWidth) ||
                other.dimensionWidth == dimensionWidth) &&
            (identical(other.dimensionHeight, dimensionHeight) ||
                other.dimensionHeight == dimensionHeight) &&
            (identical(other.dimensionLength, dimensionLength) ||
                other.dimensionLength == dimensionLength) &&
            (identical(other.dimensionWeight, dimensionWeight) ||
                other.dimensionWeight == dimensionWeight) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.seller, seller) || other.seller == seller) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.priceDeal, priceDeal) ||
                other.priceDeal == priceDeal));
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
        dimensionWidth,
        dimensionHeight,
        dimensionLength,
        dimensionWeight,
        brand,
        material,
        stock,
        sku,
        const DeepCollectionEquality().hash(_tags),
        condition,
        seller,
        createdAt,
        const DeepCollectionEquality().hash(_images),
        priceDeal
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
      {@HiveField(0) required final int id,
      @HiveField(1)
      @JsonKey(name: 'category_id')
      required final int? categoryId,
      @HiveField(2) required final String title,
      @HiveField(3) required final String description,
      @HiveField(4) required final String price,
      @HiveField(5)
      @JsonKey(name: 'dimension_width')
      required final num dimensionWidth,
      @HiveField(6)
      @JsonKey(name: 'dimension_height')
      required final num dimensionHeight,
      @HiveField(7)
      @JsonKey(name: 'dimension_length')
      required final num dimensionLength,
      @HiveField(8)
      @JsonKey(name: 'dimension_weight')
      required final num dimensionWeight,
      @HiveField(9) required final String brand,
      @HiveField(10) required final String material,
      @HiveField(11) required final int stock,
      @HiveField(12) required final String sku,
      @HiveField(13) required final List<String> tags,
      @HiveField(14) required final String condition,
      @HiveField(15) required final ProductSeller seller,
      @HiveField(16)
      @JsonKey(name: 'created_at')
      required final String createdAt,
      @HiveField(17) required final List<ProductImage> images,
      @HiveField(18)
      @JsonKey(name: 'price_deal')
      required final String? priceDeal}) = _$ProductDataImpl;
  _ProductData._() : super._();

  factory _ProductData.fromJson(Map<String, dynamic> json) =
      _$ProductDataImpl.fromJson;

  @override
  @HiveField(0)
  int get id;
  @override
  @HiveField(1)
  @JsonKey(name: 'category_id')
  int? get categoryId;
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
  @JsonKey(name: 'dimension_width')
  num get dimensionWidth;
  @override
  @HiveField(6)
  @JsonKey(name: 'dimension_height')
  num get dimensionHeight;
  @override
  @HiveField(7)
  @JsonKey(name: 'dimension_length')
  num get dimensionLength;
  @override
  @HiveField(8)
  @JsonKey(name: 'dimension_weight')
  num get dimensionWeight;
  @override
  @HiveField(9)
  String get brand;
  @override
  @HiveField(10)
  String get material;
  @override
  @HiveField(11)
  int get stock;
  @override
  @HiveField(12)
  String get sku;
  @override
  @HiveField(13)
  List<String> get tags;
  @override
  @HiveField(14)
  String get condition;
  @override
  @HiveField(15)
  ProductSeller get seller;
  @override
  @HiveField(16)
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @HiveField(17)
  List<ProductImage> get images;
  @override
  @HiveField(18)
  @JsonKey(name: 'price_deal')
  String? get priceDeal;
  @override
  @JsonKey(ignore: true)
  _$$ProductDataImplCopyWith<_$ProductDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductImage _$ProductImageFromJson(Map<String, dynamic> json) {
  return _ProductImage.fromJson(json);
}

/// @nodoc
mixin _$ProductImage {
  @HiveField(0)
  int get id => throw _privateConstructorUsedError;
  @HiveField(2)
  String get image => throw _privateConstructorUsedError;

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
  $Res call({@HiveField(0) int id, @HiveField(2) String image});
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
    Object? image = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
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
  $Res call({@HiveField(0) int id, @HiveField(2) String image});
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
    Object? image = null,
  }) {
    return _then(_$ProductImageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 3)
class _$ProductImageImpl extends _ProductImage {
  _$ProductImageImpl(
      {@HiveField(0) required this.id, @HiveField(2) required this.image})
      : super._();

  factory _$ProductImageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImageImplFromJson(json);

  @override
  @HiveField(0)
  final int id;
  @override
  @HiveField(2)
  final String image;

  @override
  String toString() {
    return 'ProductImage(id: $id, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, image);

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
      {@HiveField(0) required final int id,
      @HiveField(2) required final String image}) = _$ProductImageImpl;
  _ProductImage._() : super._();

  factory _ProductImage.fromJson(Map<String, dynamic> json) =
      _$ProductImageImpl.fromJson;

  @override
  @HiveField(0)
  int get id;
  @override
  @HiveField(2)
  String get image;
  @override
  @JsonKey(ignore: true)
  _$$ProductImageImplCopyWith<_$ProductImageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProductSeller _$ProductSellerFromJson(Map<String, dynamic> json) {
  return _ProductSeller.fromJson(json);
}

/// @nodoc
mixin _$ProductSeller {
  @HiveField(0)
  @JsonKey(name: 'pid')
  String get sellerPid => throw _privateConstructorUsedError;
  @HiveField(1)
  @JsonKey(name: 'first_name')
  String get firstName => throw _privateConstructorUsedError;
  @HiveField(2)
  @JsonKey(name: 'last_name')
  String get lastName => throw _privateConstructorUsedError;
  @HiveField(3)
  @JsonKey(name: 'joined_date')
  String get joinedDate => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get location => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductSellerCopyWith<ProductSeller> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductSellerCopyWith<$Res> {
  factory $ProductSellerCopyWith(
          ProductSeller value, $Res Function(ProductSeller) then) =
      _$ProductSellerCopyWithImpl<$Res, ProductSeller>;
  @useResult
  $Res call(
      {@HiveField(0) @JsonKey(name: 'pid') String sellerPid,
      @HiveField(1) @JsonKey(name: 'first_name') String firstName,
      @HiveField(2) @JsonKey(name: 'last_name') String lastName,
      @HiveField(3) @JsonKey(name: 'joined_date') String joinedDate,
      @HiveField(4) String? location});
}

/// @nodoc
class _$ProductSellerCopyWithImpl<$Res, $Val extends ProductSeller>
    implements $ProductSellerCopyWith<$Res> {
  _$ProductSellerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sellerPid = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? joinedDate = null,
    Object? location = freezed,
  }) {
    return _then(_value.copyWith(
      sellerPid: null == sellerPid
          ? _value.sellerPid
          : sellerPid // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      joinedDate: null == joinedDate
          ? _value.joinedDate
          : joinedDate // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductSellerImplCopyWith<$Res>
    implements $ProductSellerCopyWith<$Res> {
  factory _$$ProductSellerImplCopyWith(
          _$ProductSellerImpl value, $Res Function(_$ProductSellerImpl) then) =
      __$$ProductSellerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) @JsonKey(name: 'pid') String sellerPid,
      @HiveField(1) @JsonKey(name: 'first_name') String firstName,
      @HiveField(2) @JsonKey(name: 'last_name') String lastName,
      @HiveField(3) @JsonKey(name: 'joined_date') String joinedDate,
      @HiveField(4) String? location});
}

/// @nodoc
class __$$ProductSellerImplCopyWithImpl<$Res>
    extends _$ProductSellerCopyWithImpl<$Res, _$ProductSellerImpl>
    implements _$$ProductSellerImplCopyWith<$Res> {
  __$$ProductSellerImplCopyWithImpl(
      _$ProductSellerImpl _value, $Res Function(_$ProductSellerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sellerPid = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? joinedDate = null,
    Object? location = freezed,
  }) {
    return _then(_$ProductSellerImpl(
      sellerPid: null == sellerPid
          ? _value.sellerPid
          : sellerPid // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      joinedDate: null == joinedDate
          ? _value.joinedDate
          : joinedDate // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 4)
class _$ProductSellerImpl extends _ProductSeller {
  _$ProductSellerImpl(
      {@HiveField(0) @JsonKey(name: 'pid') required this.sellerPid,
      @HiveField(1) @JsonKey(name: 'first_name') required this.firstName,
      @HiveField(2) @JsonKey(name: 'last_name') required this.lastName,
      @HiveField(3) @JsonKey(name: 'joined_date') required this.joinedDate,
      @HiveField(4) required this.location})
      : super._();

  factory _$ProductSellerImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductSellerImplFromJson(json);

  @override
  @HiveField(0)
  @JsonKey(name: 'pid')
  final String sellerPid;
  @override
  @HiveField(1)
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @HiveField(2)
  @JsonKey(name: 'last_name')
  final String lastName;
  @override
  @HiveField(3)
  @JsonKey(name: 'joined_date')
  final String joinedDate;
  @override
  @HiveField(4)
  final String? location;

  @override
  String toString() {
    return 'ProductSeller(sellerPid: $sellerPid, firstName: $firstName, lastName: $lastName, joinedDate: $joinedDate, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductSellerImpl &&
            (identical(other.sellerPid, sellerPid) ||
                other.sellerPid == sellerPid) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.joinedDate, joinedDate) ||
                other.joinedDate == joinedDate) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, sellerPid, firstName, lastName, joinedDate, location);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductSellerImplCopyWith<_$ProductSellerImpl> get copyWith =>
      __$$ProductSellerImplCopyWithImpl<_$ProductSellerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductSellerImplToJson(
      this,
    );
  }
}

abstract class _ProductSeller extends ProductSeller {
  factory _ProductSeller(
      {@HiveField(0) @JsonKey(name: 'pid') required final String sellerPid,
      @HiveField(1)
      @JsonKey(name: 'first_name')
      required final String firstName,
      @HiveField(2) @JsonKey(name: 'last_name') required final String lastName,
      @HiveField(3)
      @JsonKey(name: 'joined_date')
      required final String joinedDate,
      @HiveField(4) required final String? location}) = _$ProductSellerImpl;
  _ProductSeller._() : super._();

  factory _ProductSeller.fromJson(Map<String, dynamic> json) =
      _$ProductSellerImpl.fromJson;

  @override
  @HiveField(0)
  @JsonKey(name: 'pid')
  String get sellerPid;
  @override
  @HiveField(1)
  @JsonKey(name: 'first_name')
  String get firstName;
  @override
  @HiveField(2)
  @JsonKey(name: 'last_name')
  String get lastName;
  @override
  @HiveField(3)
  @JsonKey(name: 'joined_date')
  String get joinedDate;
  @override
  @HiveField(4)
  String? get location;
  @override
  @JsonKey(ignore: true)
  _$$ProductSellerImplCopyWith<_$ProductSellerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
