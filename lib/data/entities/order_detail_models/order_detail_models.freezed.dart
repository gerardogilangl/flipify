// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_detail_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderDetailModels _$OrderDetailModelsFromJson(Map<String, dynamic> json) {
  return _OrderDetailModels.fromJson(json);
}

/// @nodoc
mixin _$OrderDetailModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  OrderDetailData get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderDetailModelsCopyWith<OrderDetailModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailModelsCopyWith<$Res> {
  factory $OrderDetailModelsCopyWith(
          OrderDetailModels value, $Res Function(OrderDetailModels) then) =
      _$OrderDetailModelsCopyWithImpl<$Res, OrderDetailModels>;
  @useResult
  $Res call({bool status, String message, OrderDetailData result});

  $OrderDetailDataCopyWith<$Res> get result;
}

/// @nodoc
class _$OrderDetailModelsCopyWithImpl<$Res, $Val extends OrderDetailModels>
    implements $OrderDetailModelsCopyWith<$Res> {
  _$OrderDetailModelsCopyWithImpl(this._value, this._then);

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
              as OrderDetailData,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OrderDetailDataCopyWith<$Res> get result {
    return $OrderDetailDataCopyWith<$Res>(_value.result, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderDetailModelsImplCopyWith<$Res>
    implements $OrderDetailModelsCopyWith<$Res> {
  factory _$$OrderDetailModelsImplCopyWith(_$OrderDetailModelsImpl value,
          $Res Function(_$OrderDetailModelsImpl) then) =
      __$$OrderDetailModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, OrderDetailData result});

  @override
  $OrderDetailDataCopyWith<$Res> get result;
}

/// @nodoc
class __$$OrderDetailModelsImplCopyWithImpl<$Res>
    extends _$OrderDetailModelsCopyWithImpl<$Res, _$OrderDetailModelsImpl>
    implements _$$OrderDetailModelsImplCopyWith<$Res> {
  __$$OrderDetailModelsImplCopyWithImpl(_$OrderDetailModelsImpl _value,
      $Res Function(_$OrderDetailModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$OrderDetailModelsImpl(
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
              as OrderDetailData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderDetailModelsImpl implements _OrderDetailModels {
  _$OrderDetailModelsImpl(
      {required this.status, required this.message, required this.result});

  factory _$OrderDetailModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDetailModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  @override
  final OrderDetailData result;

  @override
  String toString() {
    return 'OrderDetailModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDetailModelsImpl &&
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
  _$$OrderDetailModelsImplCopyWith<_$OrderDetailModelsImpl> get copyWith =>
      __$$OrderDetailModelsImplCopyWithImpl<_$OrderDetailModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDetailModelsImplToJson(
      this,
    );
  }
}

abstract class _OrderDetailModels implements OrderDetailModels {
  factory _OrderDetailModels(
      {required final bool status,
      required final String message,
      required final OrderDetailData result}) = _$OrderDetailModelsImpl;

  factory _OrderDetailModels.fromJson(Map<String, dynamic> json) =
      _$OrderDetailModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  OrderDetailData get result;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailModelsImplCopyWith<_$OrderDetailModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderDetailData _$OrderDetailDataFromJson(Map<String, dynamic> json) {
  return _OrderDetailData.fromJson(json);
}

/// @nodoc
mixin _$OrderDetailData {
  String get id => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get order_date => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get subtotal => throw _privateConstructorUsedError;
  String get payment_method => throw _privateConstructorUsedError;
  String get address_id => throw _privateConstructorUsedError;
  String get shipping_id => throw _privateConstructorUsedError;
  String get delivery_type => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;
  String get product_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  String? get width => throw _privateConstructorUsedError;
  String? get length => throw _privateConstructorUsedError;
  String? get height => throw _privateConstructorUsedError;
  String? get weight => throw _privateConstructorUsedError;
  int get sku => throw _privateConstructorUsedError;
  String? get deleted_at => throw _privateConstructorUsedError;
  String get category_id => throw _privateConstructorUsedError;
  String get condition_id => throw _privateConstructorUsedError;
  String get brand_id => throw _privateConstructorUsedError;
  String get material_id => throw _privateConstructorUsedError;
  List<String> get product_image => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderDetailDataCopyWith<OrderDetailData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailDataCopyWith<$Res> {
  factory $OrderDetailDataCopyWith(
          OrderDetailData value, $Res Function(OrderDetailData) then) =
      _$OrderDetailDataCopyWithImpl<$Res, OrderDetailData>;
  @useResult
  $Res call(
      {String id,
      String user_id,
      String order_date,
      String status,
      String subtotal,
      String payment_method,
      String address_id,
      String shipping_id,
      String delivery_type,
      String created_at,
      String? updated_at,
      String product_id,
      String title,
      String description,
      String price,
      String? width,
      String? length,
      String? height,
      String? weight,
      int sku,
      String? deleted_at,
      String category_id,
      String condition_id,
      String brand_id,
      String material_id,
      List<String> product_image});
}

/// @nodoc
class _$OrderDetailDataCopyWithImpl<$Res, $Val extends OrderDetailData>
    implements $OrderDetailDataCopyWith<$Res> {
  _$OrderDetailDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? order_date = null,
    Object? status = null,
    Object? subtotal = null,
    Object? payment_method = null,
    Object? address_id = null,
    Object? shipping_id = null,
    Object? delivery_type = null,
    Object? created_at = null,
    Object? updated_at = freezed,
    Object? product_id = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? width = freezed,
    Object? length = freezed,
    Object? height = freezed,
    Object? weight = freezed,
    Object? sku = null,
    Object? deleted_at = freezed,
    Object? category_id = null,
    Object? condition_id = null,
    Object? brand_id = null,
    Object? material_id = null,
    Object? product_image = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      order_date: null == order_date
          ? _value.order_date
          : order_date // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as String,
      payment_method: null == payment_method
          ? _value.payment_method
          : payment_method // ignore: cast_nullable_to_non_nullable
              as String,
      address_id: null == address_id
          ? _value.address_id
          : address_id // ignore: cast_nullable_to_non_nullable
              as String,
      shipping_id: null == shipping_id
          ? _value.shipping_id
          : shipping_id // ignore: cast_nullable_to_non_nullable
              as String,
      delivery_type: null == delivery_type
          ? _value.delivery_type
          : delivery_type // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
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
      length: freezed == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as int,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as String?,
      category_id: null == category_id
          ? _value.category_id
          : category_id // ignore: cast_nullable_to_non_nullable
              as String,
      condition_id: null == condition_id
          ? _value.condition_id
          : condition_id // ignore: cast_nullable_to_non_nullable
              as String,
      brand_id: null == brand_id
          ? _value.brand_id
          : brand_id // ignore: cast_nullable_to_non_nullable
              as String,
      material_id: null == material_id
          ? _value.material_id
          : material_id // ignore: cast_nullable_to_non_nullable
              as String,
      product_image: null == product_image
          ? _value.product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderDetailDataImplCopyWith<$Res>
    implements $OrderDetailDataCopyWith<$Res> {
  factory _$$OrderDetailDataImplCopyWith(_$OrderDetailDataImpl value,
          $Res Function(_$OrderDetailDataImpl) then) =
      __$$OrderDetailDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String user_id,
      String order_date,
      String status,
      String subtotal,
      String payment_method,
      String address_id,
      String shipping_id,
      String delivery_type,
      String created_at,
      String? updated_at,
      String product_id,
      String title,
      String description,
      String price,
      String? width,
      String? length,
      String? height,
      String? weight,
      int sku,
      String? deleted_at,
      String category_id,
      String condition_id,
      String brand_id,
      String material_id,
      List<String> product_image});
}

/// @nodoc
class __$$OrderDetailDataImplCopyWithImpl<$Res>
    extends _$OrderDetailDataCopyWithImpl<$Res, _$OrderDetailDataImpl>
    implements _$$OrderDetailDataImplCopyWith<$Res> {
  __$$OrderDetailDataImplCopyWithImpl(
      _$OrderDetailDataImpl _value, $Res Function(_$OrderDetailDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? order_date = null,
    Object? status = null,
    Object? subtotal = null,
    Object? payment_method = null,
    Object? address_id = null,
    Object? shipping_id = null,
    Object? delivery_type = null,
    Object? created_at = null,
    Object? updated_at = freezed,
    Object? product_id = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? width = freezed,
    Object? length = freezed,
    Object? height = freezed,
    Object? weight = freezed,
    Object? sku = null,
    Object? deleted_at = freezed,
    Object? category_id = null,
    Object? condition_id = null,
    Object? brand_id = null,
    Object? material_id = null,
    Object? product_image = null,
  }) {
    return _then(_$OrderDetailDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      order_date: null == order_date
          ? _value.order_date
          : order_date // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as String,
      payment_method: null == payment_method
          ? _value.payment_method
          : payment_method // ignore: cast_nullable_to_non_nullable
              as String,
      address_id: null == address_id
          ? _value.address_id
          : address_id // ignore: cast_nullable_to_non_nullable
              as String,
      shipping_id: null == shipping_id
          ? _value.shipping_id
          : shipping_id // ignore: cast_nullable_to_non_nullable
              as String,
      delivery_type: null == delivery_type
          ? _value.delivery_type
          : delivery_type // ignore: cast_nullable_to_non_nullable
              as String,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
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
      length: freezed == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String?,
      height: freezed == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String?,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as int,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as String?,
      category_id: null == category_id
          ? _value.category_id
          : category_id // ignore: cast_nullable_to_non_nullable
              as String,
      condition_id: null == condition_id
          ? _value.condition_id
          : condition_id // ignore: cast_nullable_to_non_nullable
              as String,
      brand_id: null == brand_id
          ? _value.brand_id
          : brand_id // ignore: cast_nullable_to_non_nullable
              as String,
      material_id: null == material_id
          ? _value.material_id
          : material_id // ignore: cast_nullable_to_non_nullable
              as String,
      product_image: null == product_image
          ? _value._product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderDetailDataImpl implements _OrderDetailData {
  _$OrderDetailDataImpl(
      {required this.id,
      required this.user_id,
      required this.order_date,
      required this.status,
      required this.subtotal,
      required this.payment_method,
      required this.address_id,
      required this.shipping_id,
      required this.delivery_type,
      required this.created_at,
      required this.updated_at,
      required this.product_id,
      required this.title,
      required this.description,
      required this.price,
      required this.width,
      required this.length,
      required this.height,
      required this.weight,
      required this.sku,
      required this.deleted_at,
      required this.category_id,
      required this.condition_id,
      required this.brand_id,
      required this.material_id,
      required final List<String> product_image})
      : _product_image = product_image;

  factory _$OrderDetailDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDetailDataImplFromJson(json);

  @override
  final String id;
  @override
  final String user_id;
  @override
  final String order_date;
  @override
  final String status;
  @override
  final String subtotal;
  @override
  final String payment_method;
  @override
  final String address_id;
  @override
  final String shipping_id;
  @override
  final String delivery_type;
  @override
  final String created_at;
  @override
  final String? updated_at;
  @override
  final String product_id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String price;
  @override
  final String? width;
  @override
  final String? length;
  @override
  final String? height;
  @override
  final String? weight;
  @override
  final int sku;
  @override
  final String? deleted_at;
  @override
  final String category_id;
  @override
  final String condition_id;
  @override
  final String brand_id;
  @override
  final String material_id;
  final List<String> _product_image;
  @override
  List<String> get product_image {
    if (_product_image is EqualUnmodifiableListView) return _product_image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_product_image);
  }

  @override
  String toString() {
    return 'OrderDetailData(id: $id, user_id: $user_id, order_date: $order_date, status: $status, subtotal: $subtotal, payment_method: $payment_method, address_id: $address_id, shipping_id: $shipping_id, delivery_type: $delivery_type, created_at: $created_at, updated_at: $updated_at, product_id: $product_id, title: $title, description: $description, price: $price, width: $width, length: $length, height: $height, weight: $weight, sku: $sku, deleted_at: $deleted_at, category_id: $category_id, condition_id: $condition_id, brand_id: $brand_id, material_id: $material_id, product_image: $product_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDetailDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.order_date, order_date) ||
                other.order_date == order_date) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.payment_method, payment_method) ||
                other.payment_method == payment_method) &&
            (identical(other.address_id, address_id) ||
                other.address_id == address_id) &&
            (identical(other.shipping_id, shipping_id) ||
                other.shipping_id == shipping_id) &&
            (identical(other.delivery_type, delivery_type) ||
                other.delivery_type == delivery_type) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.updated_at, updated_at) ||
                other.updated_at == updated_at) &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.length, length) || other.length == length) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.deleted_at, deleted_at) ||
                other.deleted_at == deleted_at) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.condition_id, condition_id) ||
                other.condition_id == condition_id) &&
            (identical(other.brand_id, brand_id) ||
                other.brand_id == brand_id) &&
            (identical(other.material_id, material_id) ||
                other.material_id == material_id) &&
            const DeepCollectionEquality()
                .equals(other._product_image, _product_image));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        user_id,
        order_date,
        status,
        subtotal,
        payment_method,
        address_id,
        shipping_id,
        delivery_type,
        created_at,
        updated_at,
        product_id,
        title,
        description,
        price,
        width,
        length,
        height,
        weight,
        sku,
        deleted_at,
        category_id,
        condition_id,
        brand_id,
        material_id,
        const DeepCollectionEquality().hash(_product_image)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderDetailDataImplCopyWith<_$OrderDetailDataImpl> get copyWith =>
      __$$OrderDetailDataImplCopyWithImpl<_$OrderDetailDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDetailDataImplToJson(
      this,
    );
  }
}

abstract class _OrderDetailData implements OrderDetailData {
  factory _OrderDetailData(
      {required final String id,
      required final String user_id,
      required final String order_date,
      required final String status,
      required final String subtotal,
      required final String payment_method,
      required final String address_id,
      required final String shipping_id,
      required final String delivery_type,
      required final String created_at,
      required final String? updated_at,
      required final String product_id,
      required final String title,
      required final String description,
      required final String price,
      required final String? width,
      required final String? length,
      required final String? height,
      required final String? weight,
      required final int sku,
      required final String? deleted_at,
      required final String category_id,
      required final String condition_id,
      required final String brand_id,
      required final String material_id,
      required final List<String> product_image}) = _$OrderDetailDataImpl;

  factory _OrderDetailData.fromJson(Map<String, dynamic> json) =
      _$OrderDetailDataImpl.fromJson;

  @override
  String get id;
  @override
  String get user_id;
  @override
  String get order_date;
  @override
  String get status;
  @override
  String get subtotal;
  @override
  String get payment_method;
  @override
  String get address_id;
  @override
  String get shipping_id;
  @override
  String get delivery_type;
  @override
  String get created_at;
  @override
  String? get updated_at;
  @override
  String get product_id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get price;
  @override
  String? get width;
  @override
  String? get length;
  @override
  String? get height;
  @override
  String? get weight;
  @override
  int get sku;
  @override
  String? get deleted_at;
  @override
  String get category_id;
  @override
  String get condition_id;
  @override
  String get brand_id;
  @override
  String get material_id;
  @override
  List<String> get product_image;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailDataImplCopyWith<_$OrderDetailDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
