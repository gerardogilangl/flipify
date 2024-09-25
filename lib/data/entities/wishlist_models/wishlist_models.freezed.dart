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
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'product_detail')
  WishlistProductDetail get productDetail => throw _privateConstructorUsedError;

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
      {int id,
      @JsonKey(name: 'product_detail') WishlistProductDetail productDetail});

  $WishlistProductDetailCopyWith<$Res> get productDetail;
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
    Object? id = null,
    Object? productDetail = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      productDetail: null == productDetail
          ? _value.productDetail
          : productDetail // ignore: cast_nullable_to_non_nullable
              as WishlistProductDetail,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $WishlistProductDetailCopyWith<$Res> get productDetail {
    return $WishlistProductDetailCopyWith<$Res>(_value.productDetail, (value) {
      return _then(_value.copyWith(productDetail: value) as $Val);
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
      {int id,
      @JsonKey(name: 'product_detail') WishlistProductDetail productDetail});

  @override
  $WishlistProductDetailCopyWith<$Res> get productDetail;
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
    Object? id = null,
    Object? productDetail = null,
  }) {
    return _then(_$WishlistDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      productDetail: null == productDetail
          ? _value.productDetail
          : productDetail // ignore: cast_nullable_to_non_nullable
              as WishlistProductDetail,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WishlistDataImpl implements _WishlistData {
  _$WishlistDataImpl(
      {required this.id,
      @JsonKey(name: 'product_detail') required this.productDetail});

  factory _$WishlistDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistDataImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'product_detail')
  final WishlistProductDetail productDetail;

  @override
  String toString() {
    return 'WishlistData(id: $id, productDetail: $productDetail)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productDetail, productDetail) ||
                other.productDetail == productDetail));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, productDetail);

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
      {required final int id,
      @JsonKey(name: 'product_detail')
      required final WishlistProductDetail productDetail}) = _$WishlistDataImpl;

  factory _WishlistData.fromJson(Map<String, dynamic> json) =
      _$WishlistDataImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'product_detail')
  WishlistProductDetail get productDetail;
  @override
  @JsonKey(ignore: true)
  _$$WishlistDataImplCopyWith<_$WishlistDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WishlistProductDetail _$WishlistProductDetailFromJson(
    Map<String, dynamic> json) {
  return _WishlistProductDetail.fromJson(json);
}

/// @nodoc
mixin _$WishlistProductDetail {
  int get id => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  ProductSeller? get seller => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WishlistProductDetailCopyWith<WishlistProductDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WishlistProductDetailCopyWith<$Res> {
  factory $WishlistProductDetailCopyWith(WishlistProductDetail value,
          $Res Function(WishlistProductDetail) then) =
      _$WishlistProductDetailCopyWithImpl<$Res, WishlistProductDetail>;
  @useResult
  $Res call(
      {int id,
      List<String> images,
      double price,
      ProductSeller? seller,
      String title});

  $ProductSellerCopyWith<$Res>? get seller;
}

/// @nodoc
class _$WishlistProductDetailCopyWithImpl<$Res,
        $Val extends WishlistProductDetail>
    implements $WishlistProductDetailCopyWith<$Res> {
  _$WishlistProductDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? images = null,
    Object? price = null,
    Object? seller = freezed,
    Object? title = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      seller: freezed == seller
          ? _value.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as ProductSeller?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProductSellerCopyWith<$Res>? get seller {
    if (_value.seller == null) {
      return null;
    }

    return $ProductSellerCopyWith<$Res>(_value.seller!, (value) {
      return _then(_value.copyWith(seller: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WishlistProductDetailImplCopyWith<$Res>
    implements $WishlistProductDetailCopyWith<$Res> {
  factory _$$WishlistProductDetailImplCopyWith(
          _$WishlistProductDetailImpl value,
          $Res Function(_$WishlistProductDetailImpl) then) =
      __$$WishlistProductDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      List<String> images,
      double price,
      ProductSeller? seller,
      String title});

  @override
  $ProductSellerCopyWith<$Res>? get seller;
}

/// @nodoc
class __$$WishlistProductDetailImplCopyWithImpl<$Res>
    extends _$WishlistProductDetailCopyWithImpl<$Res,
        _$WishlistProductDetailImpl>
    implements _$$WishlistProductDetailImplCopyWith<$Res> {
  __$$WishlistProductDetailImplCopyWithImpl(_$WishlistProductDetailImpl _value,
      $Res Function(_$WishlistProductDetailImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? images = null,
    Object? price = null,
    Object? seller = freezed,
    Object? title = null,
  }) {
    return _then(_$WishlistProductDetailImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      seller: freezed == seller
          ? _value.seller
          : seller // ignore: cast_nullable_to_non_nullable
              as ProductSeller?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WishlistProductDetailImpl implements _WishlistProductDetail {
  _$WishlistProductDetailImpl(
      {required this.id,
      required final List<String> images,
      required this.price,
      required this.seller,
      required this.title})
      : _images = images;

  factory _$WishlistProductDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$WishlistProductDetailImplFromJson(json);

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
  final double price;
  @override
  final ProductSeller? seller;
  @override
  final String title;

  @override
  String toString() {
    return 'WishlistProductDetail(id: $id, images: $images, price: $price, seller: $seller, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WishlistProductDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.seller, seller) || other.seller == seller) &&
            (identical(other.title, title) || other.title == title));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id,
      const DeepCollectionEquality().hash(_images), price, seller, title);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WishlistProductDetailImplCopyWith<_$WishlistProductDetailImpl>
      get copyWith => __$$WishlistProductDetailImplCopyWithImpl<
          _$WishlistProductDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WishlistProductDetailImplToJson(
      this,
    );
  }
}

abstract class _WishlistProductDetail implements WishlistProductDetail {
  factory _WishlistProductDetail(
      {required final int id,
      required final List<String> images,
      required final double price,
      required final ProductSeller? seller,
      required final String title}) = _$WishlistProductDetailImpl;

  factory _WishlistProductDetail.fromJson(Map<String, dynamic> json) =
      _$WishlistProductDetailImpl.fromJson;

  @override
  int get id;
  @override
  List<String> get images;
  @override
  double get price;
  @override
  ProductSeller? get seller;
  @override
  String get title;
  @override
  @JsonKey(ignore: true)
  _$$WishlistProductDetailImplCopyWith<_$WishlistProductDetailImpl>
      get copyWith => throw _privateConstructorUsedError;
}
