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
  List<WishlistData> get data => throw _privateConstructorUsedError;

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
  $Res call({List<WishlistData> data});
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
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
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
  $Res call({List<WishlistData> data});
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
    Object? data = null,
  }) {
    return _then(_$WishlistModelsImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<WishlistData>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WishlistModelsImpl implements _WishlistModels {
  _$WishlistModelsImpl({required final List<WishlistData> data}) : _data = data;

  factory _$WishlistModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistModelsImplFromJson(json);

  final List<WishlistData> _data;
  @override
  List<WishlistData> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'WishlistModels(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistModelsImpl &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_data));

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
  factory _WishlistModels({required final List<WishlistData> data}) =
      _$WishlistModelsImpl;

  factory _WishlistModels.fromJson(Map<String, dynamic> json) =
      _$WishlistModelsImpl.fromJson;

  @override
  List<WishlistData> get data;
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
  String get brand => throw _privateConstructorUsedError;
  int? get category_id => throw _privateConstructorUsedError;
  String get condition => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get dimension_height => throw _privateConstructorUsedError;
  int get dimension_length => throw _privateConstructorUsedError;
  int get dimension_weight => throw _privateConstructorUsedError;
  int get dimension_width => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  ProductSeller get seller => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  int get stock => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;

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
  $Res call(
      {String brand,
      int? category_id,
      String condition,
      String created_at,
      String description,
      int dimension_height,
      int dimension_length,
      int dimension_weight,
      int dimension_width,
      int id,
      List<String> images,
      String material,
      String price,
      ProductSeller seller,
      String sku,
      int stock,
      List<String> tags,
      String title});

  $ProductSellerCopyWith<$Res> get seller;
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
    Object? brand = null,
    Object? category_id = freezed,
    Object? condition = null,
    Object? created_at = null,
    Object? description = null,
    Object? dimension_height = null,
    Object? dimension_length = null,
    Object? dimension_weight = null,
    Object? dimension_width = null,
    Object? id = null,
    Object? images = null,
    Object? material = null,
    Object? price = null,
    Object? seller = null,
    Object? sku = null,
    Object? stock = null,
    Object? tags = null,
    Object? title = null,
  }) {
    return _then(_value.copyWith(
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String,
      category_id: freezed == category_id
          ? _value.category_id
          : category_id // ignore: cast_nullable_to_non_nullable
              as int?,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      dimension_height: null == dimension_height
          ? _value.dimension_height
          : dimension_height // ignore: cast_nullable_to_non_nullable
              as int,
      dimension_length: null == dimension_length
          ? _value.dimension_length
          : dimension_length // ignore: cast_nullable_to_non_nullable
              as int,
      dimension_weight: null == dimension_weight
          ? _value.dimension_weight
          : dimension_weight // ignore: cast_nullable_to_non_nullable
              as int,
      dimension_width: null == dimension_width
          ? _value.dimension_width
          : dimension_width // ignore: cast_nullable_to_non_nullable
              as int,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
      seller: null == seller
          ? _value.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as ProductSeller,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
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
abstract class _$$WishlistDataImplCopyWith<$Res>
    implements $WishlistDataCopyWith<$Res> {
  factory _$$WishlistDataImplCopyWith(
          _$WishlistDataImpl value, $Res Function(_$WishlistDataImpl) then) =
      __$$WishlistDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String brand,
      int? category_id,
      String condition,
      String created_at,
      String description,
      int dimension_height,
      int dimension_length,
      int dimension_weight,
      int dimension_width,
      int id,
      List<String> images,
      String material,
      String price,
      ProductSeller seller,
      String sku,
      int stock,
      List<String> tags,
      String title});

  @override
  $ProductSellerCopyWith<$Res> get seller;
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
    Object? brand = null,
    Object? category_id = freezed,
    Object? condition = null,
    Object? created_at = null,
    Object? description = null,
    Object? dimension_height = null,
    Object? dimension_length = null,
    Object? dimension_weight = null,
    Object? dimension_width = null,
    Object? id = null,
    Object? images = null,
    Object? material = null,
    Object? price = null,
    Object? seller = null,
    Object? sku = null,
    Object? stock = null,
    Object? tags = null,
    Object? title = null,
  }) {
    return _then(_$WishlistDataImpl(
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String,
      category_id: freezed == category_id
          ? _value.category_id
          : category_id // ignore: cast_nullable_to_non_nullable
              as int?,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      dimension_height: null == dimension_height
          ? _value.dimension_height
          : dimension_height // ignore: cast_nullable_to_non_nullable
              as int,
      dimension_length: null == dimension_length
          ? _value.dimension_length
          : dimension_length // ignore: cast_nullable_to_non_nullable
              as int,
      dimension_weight: null == dimension_weight
          ? _value.dimension_weight
          : dimension_weight // ignore: cast_nullable_to_non_nullable
              as int,
      dimension_width: null == dimension_width
          ? _value.dimension_width
          : dimension_width // ignore: cast_nullable_to_non_nullable
              as int,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
      seller: null == seller
          ? _value.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as ProductSeller,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WishlistDataImpl implements _WishlistData {
  _$WishlistDataImpl(
      {required this.brand,
      required this.category_id,
      required this.condition,
      required this.created_at,
      required this.description,
      required this.dimension_height,
      required this.dimension_length,
      required this.dimension_weight,
      required this.dimension_width,
      required this.id,
      required final List<String> images,
      required this.material,
      required this.price,
      required this.seller,
      required this.sku,
      required this.stock,
      required final List<String> tags,
      required this.title})
      : _images = images,
        _tags = tags;

  factory _$WishlistDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistDataImplFromJson(json);

  @override
  final String brand;
  @override
  final int? category_id;
  @override
  final String condition;
  @override
  final String created_at;
  @override
  final String description;
  @override
  final int dimension_height;
  @override
  final int dimension_length;
  @override
  final int dimension_weight;
  @override
  final int dimension_width;
  @override
  final int id;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final String material;
  @override
  final String price;
  @override
  final ProductSeller seller;
  @override
  final String sku;
  @override
  final int stock;
  final List<String> _tags;
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String title;

  @override
  String toString() {
    return 'WishlistData(brand: $brand, category_id: $category_id, condition: $condition, created_at: $created_at, description: $description, dimension_height: $dimension_height, dimension_length: $dimension_length, dimension_weight: $dimension_weight, dimension_width: $dimension_width, id: $id, images: $images, material: $material, price: $price, seller: $seller, sku: $sku, stock: $stock, tags: $tags, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistDataImpl &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.dimension_height, dimension_height) ||
                other.dimension_height == dimension_height) &&
            (identical(other.dimension_length, dimension_length) ||
                other.dimension_length == dimension_length) &&
            (identical(other.dimension_weight, dimension_weight) ||
                other.dimension_weight == dimension_weight) &&
            (identical(other.dimension_width, dimension_width) ||
                other.dimension_width == dimension_width) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.seller, seller) || other.seller == seller) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.title, title) || other.title == title));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      brand,
      category_id,
      condition,
      created_at,
      description,
      dimension_height,
      dimension_length,
      dimension_weight,
      dimension_width,
      id,
      const DeepCollectionEquality().hash(_images),
      material,
      price,
      seller,
      sku,
      stock,
      const DeepCollectionEquality().hash(_tags),
      title);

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
      {required final String brand,
      required final int? category_id,
      required final String condition,
      required final String created_at,
      required final String description,
      required final int dimension_height,
      required final int dimension_length,
      required final int dimension_weight,
      required final int dimension_width,
      required final int id,
      required final List<String> images,
      required final String material,
      required final String price,
      required final ProductSeller seller,
      required final String sku,
      required final int stock,
      required final List<String> tags,
      required final String title}) = _$WishlistDataImpl;

  factory _WishlistData.fromJson(Map<String, dynamic> json) =
      _$WishlistDataImpl.fromJson;

  @override
  String get brand;
  @override
  int? get category_id;
  @override
  String get condition;
  @override
  String get created_at;
  @override
  String get description;
  @override
  int get dimension_height;
  @override
  int get dimension_length;
  @override
  int get dimension_weight;
  @override
  int get dimension_width;
  @override
  int get id;
  @override
  List<String> get images;
  @override
  String get material;
  @override
  String get price;
  @override
  ProductSeller get seller;
  @override
  String get sku;
  @override
  int get stock;
  @override
  List<String> get tags;
  @override
  String get title;
  @override
  @JsonKey(ignore: true)
  _$$WishlistDataImplCopyWith<_$WishlistDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
