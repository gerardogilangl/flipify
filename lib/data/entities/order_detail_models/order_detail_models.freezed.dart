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
  OrderDetailResult get result => throw _privateConstructorUsedError;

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
  $Res call({bool status, String message, OrderDetailResult result});

  $OrderDetailResultCopyWith<$Res> get result;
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
              as OrderDetailResult,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OrderDetailResultCopyWith<$Res> get result {
    return $OrderDetailResultCopyWith<$Res>(_value.result, (value) {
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
  $Res call({bool status, String message, OrderDetailResult result});

  @override
  $OrderDetailResultCopyWith<$Res> get result;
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
              as OrderDetailResult,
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
  final OrderDetailResult result;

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
      required final OrderDetailResult result}) = _$OrderDetailModelsImpl;

  factory _OrderDetailModels.fromJson(Map<String, dynamic> json) =
      _$OrderDetailModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  OrderDetailResult get result;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailModelsImplCopyWith<_$OrderDetailModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderDetailResult _$OrderDetailResultFromJson(Map<String, dynamic> json) {
  return _OrderDetailResult.fromJson(json);
}

/// @nodoc
mixin _$OrderDetailResult {
  OrderDetailData get data => throw _privateConstructorUsedError;
  List<OrderDetailProduct> get product => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderDetailResultCopyWith<OrderDetailResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailResultCopyWith<$Res> {
  factory $OrderDetailResultCopyWith(
          OrderDetailResult value, $Res Function(OrderDetailResult) then) =
      _$OrderDetailResultCopyWithImpl<$Res, OrderDetailResult>;
  @useResult
  $Res call({OrderDetailData data, List<OrderDetailProduct> product});

  $OrderDetailDataCopyWith<$Res> get data;
}

/// @nodoc
class _$OrderDetailResultCopyWithImpl<$Res, $Val extends OrderDetailResult>
    implements $OrderDetailResultCopyWith<$Res> {
  _$OrderDetailResultCopyWithImpl(this._value, this._then);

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
              as OrderDetailData,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as List<OrderDetailProduct>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OrderDetailDataCopyWith<$Res> get data {
    return $OrderDetailDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderDetailResultImplCopyWith<$Res>
    implements $OrderDetailResultCopyWith<$Res> {
  factory _$$OrderDetailResultImplCopyWith(_$OrderDetailResultImpl value,
          $Res Function(_$OrderDetailResultImpl) then) =
      __$$OrderDetailResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OrderDetailData data, List<OrderDetailProduct> product});

  @override
  $OrderDetailDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$OrderDetailResultImplCopyWithImpl<$Res>
    extends _$OrderDetailResultCopyWithImpl<$Res, _$OrderDetailResultImpl>
    implements _$$OrderDetailResultImplCopyWith<$Res> {
  __$$OrderDetailResultImplCopyWithImpl(_$OrderDetailResultImpl _value,
      $Res Function(_$OrderDetailResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? product = null,
  }) {
    return _then(_$OrderDetailResultImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as OrderDetailData,
      product: null == product
          ? _value._product
          : product // ignore: cast_nullable_to_non_nullable
              as List<OrderDetailProduct>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderDetailResultImpl implements _OrderDetailResult {
  _$OrderDetailResultImpl(
      {required this.data, required final List<OrderDetailProduct> product})
      : _product = product;

  factory _$OrderDetailResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDetailResultImplFromJson(json);

  @override
  final OrderDetailData data;
  final List<OrderDetailProduct> _product;
  @override
  List<OrderDetailProduct> get product {
    if (_product is EqualUnmodifiableListView) return _product;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_product);
  }

  @override
  String toString() {
    return 'OrderDetailResult(data: $data, product: $product)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDetailResultImpl &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other._product, _product));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, data, const DeepCollectionEquality().hash(_product));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderDetailResultImplCopyWith<_$OrderDetailResultImpl> get copyWith =>
      __$$OrderDetailResultImplCopyWithImpl<_$OrderDetailResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDetailResultImplToJson(
      this,
    );
  }
}

abstract class _OrderDetailResult implements OrderDetailResult {
  factory _OrderDetailResult(
          {required final OrderDetailData data,
          required final List<OrderDetailProduct> product}) =
      _$OrderDetailResultImpl;

  factory _OrderDetailResult.fromJson(Map<String, dynamic> json) =
      _$OrderDetailResultImpl.fromJson;

  @override
  OrderDetailData get data;
  @override
  List<OrderDetailProduct> get product;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailResultImplCopyWith<_$OrderDetailResultImpl> get copyWith =>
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
  String get delivery_type => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;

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
      String delivery_type,
      String created_at,
      String? updated_at});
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
    Object? delivery_type = null,
    Object? created_at = null,
    Object? updated_at = freezed,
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
      String delivery_type,
      String created_at,
      String? updated_at});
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
    Object? delivery_type = null,
    Object? created_at = null,
    Object? updated_at = freezed,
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
      required this.delivery_type,
      required this.created_at,
      required this.updated_at});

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
  final String delivery_type;
  @override
  final String created_at;
  @override
  final String? updated_at;

  @override
  String toString() {
    return 'OrderDetailData(id: $id, user_id: $user_id, order_date: $order_date, status: $status, subtotal: $subtotal, payment_method: $payment_method, address_id: $address_id, delivery_type: $delivery_type, created_at: $created_at, updated_at: $updated_at)';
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
            (identical(other.delivery_type, delivery_type) ||
                other.delivery_type == delivery_type) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.updated_at, updated_at) ||
                other.updated_at == updated_at));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      user_id,
      order_date,
      status,
      subtotal,
      payment_method,
      address_id,
      delivery_type,
      created_at,
      updated_at);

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
      required final String delivery_type,
      required final String created_at,
      required final String? updated_at}) = _$OrderDetailDataImpl;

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
  String get delivery_type;
  @override
  String get created_at;
  @override
  String? get updated_at;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailDataImplCopyWith<_$OrderDetailDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderDetailProduct _$OrderDetailProductFromJson(Map<String, dynamic> json) {
  return _OrderDetailProduct.fromJson(json);
}

/// @nodoc
mixin _$OrderDetailProduct {
  String get id => throw _privateConstructorUsedError;
  String get product_id => throw _privateConstructorUsedError;
  String get order_shipping_id => throw _privateConstructorUsedError;
  int get qty => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String? get updated_at => throw _privateConstructorUsedError;
  String get order_id => throw _privateConstructorUsedError;
  String get seller_id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get width => throw _privateConstructorUsedError;
  String get length => throw _privateConstructorUsedError;
  String get height => throw _privateConstructorUsedError;
  String get weight => throw _privateConstructorUsedError;
  int get sku => throw _privateConstructorUsedError;
  String? get deleted_at => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  String get category_id => throw _privateConstructorUsedError;
  String get condition_id => throw _privateConstructorUsedError;
  String get brand_id => throw _privateConstructorUsedError;
  String get material_id => throw _privateConstructorUsedError;
  String get shipping_id => throw _privateConstructorUsedError;
  String get from_address_id => throw _privateConstructorUsedError;
  String get to_address_id => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<String> get product_image => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderDetailProductCopyWith<OrderDetailProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailProductCopyWith<$Res> {
  factory $OrderDetailProductCopyWith(
          OrderDetailProduct value, $Res Function(OrderDetailProduct) then) =
      _$OrderDetailProductCopyWithImpl<$Res, OrderDetailProduct>;
  @useResult
  $Res call(
      {String id,
      String product_id,
      String order_shipping_id,
      int qty,
      String price,
      int total,
      String created_at,
      String? updated_at,
      String order_id,
      String seller_id,
      String title,
      String description,
      String width,
      String length,
      String height,
      String weight,
      int sku,
      String? deleted_at,
      String user_id,
      String category_id,
      String condition_id,
      String brand_id,
      String material_id,
      String shipping_id,
      String from_address_id,
      String to_address_id,
      String status,
      List<String> product_image});
}

/// @nodoc
class _$OrderDetailProductCopyWithImpl<$Res, $Val extends OrderDetailProduct>
    implements $OrderDetailProductCopyWith<$Res> {
  _$OrderDetailProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product_id = null,
    Object? order_shipping_id = null,
    Object? qty = null,
    Object? price = null,
    Object? total = null,
    Object? created_at = null,
    Object? updated_at = freezed,
    Object? order_id = null,
    Object? seller_id = null,
    Object? title = null,
    Object? description = null,
    Object? width = null,
    Object? length = null,
    Object? height = null,
    Object? weight = null,
    Object? sku = null,
    Object? deleted_at = freezed,
    Object? user_id = null,
    Object? category_id = null,
    Object? condition_id = null,
    Object? brand_id = null,
    Object? material_id = null,
    Object? shipping_id = null,
    Object? from_address_id = null,
    Object? to_address_id = null,
    Object? status = null,
    Object? product_image = null,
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
      order_shipping_id: null == order_shipping_id
          ? _value.order_shipping_id
          : order_shipping_id // ignore: cast_nullable_to_non_nullable
              as String,
      qty: null == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as int,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
      order_id: null == order_id
          ? _value.order_id
          : order_id // ignore: cast_nullable_to_non_nullable
              as String,
      seller_id: null == seller_id
          ? _value.seller_id
          : seller_id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as String,
      length: null == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as int,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as String?,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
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
      shipping_id: null == shipping_id
          ? _value.shipping_id
          : shipping_id // ignore: cast_nullable_to_non_nullable
              as String,
      from_address_id: null == from_address_id
          ? _value.from_address_id
          : from_address_id // ignore: cast_nullable_to_non_nullable
              as String,
      to_address_id: null == to_address_id
          ? _value.to_address_id
          : to_address_id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      product_image: null == product_image
          ? _value.product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderDetailProductImplCopyWith<$Res>
    implements $OrderDetailProductCopyWith<$Res> {
  factory _$$OrderDetailProductImplCopyWith(_$OrderDetailProductImpl value,
          $Res Function(_$OrderDetailProductImpl) then) =
      __$$OrderDetailProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String product_id,
      String order_shipping_id,
      int qty,
      String price,
      int total,
      String created_at,
      String? updated_at,
      String order_id,
      String seller_id,
      String title,
      String description,
      String width,
      String length,
      String height,
      String weight,
      int sku,
      String? deleted_at,
      String user_id,
      String category_id,
      String condition_id,
      String brand_id,
      String material_id,
      String shipping_id,
      String from_address_id,
      String to_address_id,
      String status,
      List<String> product_image});
}

/// @nodoc
class __$$OrderDetailProductImplCopyWithImpl<$Res>
    extends _$OrderDetailProductCopyWithImpl<$Res, _$OrderDetailProductImpl>
    implements _$$OrderDetailProductImplCopyWith<$Res> {
  __$$OrderDetailProductImplCopyWithImpl(_$OrderDetailProductImpl _value,
      $Res Function(_$OrderDetailProductImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? product_id = null,
    Object? order_shipping_id = null,
    Object? qty = null,
    Object? price = null,
    Object? total = null,
    Object? created_at = null,
    Object? updated_at = freezed,
    Object? order_id = null,
    Object? seller_id = null,
    Object? title = null,
    Object? description = null,
    Object? width = null,
    Object? length = null,
    Object? height = null,
    Object? weight = null,
    Object? sku = null,
    Object? deleted_at = freezed,
    Object? user_id = null,
    Object? category_id = null,
    Object? condition_id = null,
    Object? brand_id = null,
    Object? material_id = null,
    Object? shipping_id = null,
    Object? from_address_id = null,
    Object? to_address_id = null,
    Object? status = null,
    Object? product_image = null,
  }) {
    return _then(_$OrderDetailProductImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      product_id: null == product_id
          ? _value.product_id
          : product_id // ignore: cast_nullable_to_non_nullable
              as String,
      order_shipping_id: null == order_shipping_id
          ? _value.order_shipping_id
          : order_shipping_id // ignore: cast_nullable_to_non_nullable
              as String,
      qty: null == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as int,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      updated_at: freezed == updated_at
          ? _value.updated_at
          : updated_at // ignore: cast_nullable_to_non_nullable
              as String?,
      order_id: null == order_id
          ? _value.order_id
          : order_id // ignore: cast_nullable_to_non_nullable
              as String,
      seller_id: null == seller_id
          ? _value.seller_id
          : seller_id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as String,
      length: null == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as String,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as String,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as String,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as int,
      deleted_at: freezed == deleted_at
          ? _value.deleted_at
          : deleted_at // ignore: cast_nullable_to_non_nullable
              as String?,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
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
      shipping_id: null == shipping_id
          ? _value.shipping_id
          : shipping_id // ignore: cast_nullable_to_non_nullable
              as String,
      from_address_id: null == from_address_id
          ? _value.from_address_id
          : from_address_id // ignore: cast_nullable_to_non_nullable
              as String,
      to_address_id: null == to_address_id
          ? _value.to_address_id
          : to_address_id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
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
class _$OrderDetailProductImpl implements _OrderDetailProduct {
  _$OrderDetailProductImpl(
      {required this.id,
      required this.product_id,
      required this.order_shipping_id,
      required this.qty,
      required this.price,
      required this.total,
      required this.created_at,
      required this.updated_at,
      required this.order_id,
      required this.seller_id,
      required this.title,
      required this.description,
      required this.width,
      required this.length,
      required this.height,
      required this.weight,
      required this.sku,
      required this.deleted_at,
      required this.user_id,
      required this.category_id,
      required this.condition_id,
      required this.brand_id,
      required this.material_id,
      required this.shipping_id,
      required this.from_address_id,
      required this.to_address_id,
      required this.status,
      required final List<String> product_image})
      : _product_image = product_image;

  factory _$OrderDetailProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDetailProductImplFromJson(json);

  @override
  final String id;
  @override
  final String product_id;
  @override
  final String order_shipping_id;
  @override
  final int qty;
  @override
  final String price;
  @override
  final int total;
  @override
  final String created_at;
  @override
  final String? updated_at;
  @override
  final String order_id;
  @override
  final String seller_id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String width;
  @override
  final String length;
  @override
  final String height;
  @override
  final String weight;
  @override
  final int sku;
  @override
  final String? deleted_at;
  @override
  final String user_id;
  @override
  final String category_id;
  @override
  final String condition_id;
  @override
  final String brand_id;
  @override
  final String material_id;
  @override
  final String shipping_id;
  @override
  final String from_address_id;
  @override
  final String to_address_id;
  @override
  final String status;
  final List<String> _product_image;
  @override
  List<String> get product_image {
    if (_product_image is EqualUnmodifiableListView) return _product_image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_product_image);
  }

  @override
  String toString() {
    return 'OrderDetailProduct(id: $id, product_id: $product_id, order_shipping_id: $order_shipping_id, qty: $qty, price: $price, total: $total, created_at: $created_at, updated_at: $updated_at, order_id: $order_id, seller_id: $seller_id, title: $title, description: $description, width: $width, length: $length, height: $height, weight: $weight, sku: $sku, deleted_at: $deleted_at, user_id: $user_id, category_id: $category_id, condition_id: $condition_id, brand_id: $brand_id, material_id: $material_id, shipping_id: $shipping_id, from_address_id: $from_address_id, to_address_id: $to_address_id, status: $status, product_image: $product_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDetailProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.product_id, product_id) ||
                other.product_id == product_id) &&
            (identical(other.order_shipping_id, order_shipping_id) ||
                other.order_shipping_id == order_shipping_id) &&
            (identical(other.qty, qty) || other.qty == qty) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.updated_at, updated_at) ||
                other.updated_at == updated_at) &&
            (identical(other.order_id, order_id) ||
                other.order_id == order_id) &&
            (identical(other.seller_id, seller_id) ||
                other.seller_id == seller_id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.length, length) || other.length == length) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.deleted_at, deleted_at) ||
                other.deleted_at == deleted_at) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.category_id, category_id) ||
                other.category_id == category_id) &&
            (identical(other.condition_id, condition_id) ||
                other.condition_id == condition_id) &&
            (identical(other.brand_id, brand_id) ||
                other.brand_id == brand_id) &&
            (identical(other.material_id, material_id) ||
                other.material_id == material_id) &&
            (identical(other.shipping_id, shipping_id) ||
                other.shipping_id == shipping_id) &&
            (identical(other.from_address_id, from_address_id) ||
                other.from_address_id == from_address_id) &&
            (identical(other.to_address_id, to_address_id) ||
                other.to_address_id == to_address_id) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._product_image, _product_image));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        product_id,
        order_shipping_id,
        qty,
        price,
        total,
        created_at,
        updated_at,
        order_id,
        seller_id,
        title,
        description,
        width,
        length,
        height,
        weight,
        sku,
        deleted_at,
        user_id,
        category_id,
        condition_id,
        brand_id,
        material_id,
        shipping_id,
        from_address_id,
        to_address_id,
        status,
        const DeepCollectionEquality().hash(_product_image)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderDetailProductImplCopyWith<_$OrderDetailProductImpl> get copyWith =>
      __$$OrderDetailProductImplCopyWithImpl<_$OrderDetailProductImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDetailProductImplToJson(
      this,
    );
  }
}

abstract class _OrderDetailProduct implements OrderDetailProduct {
  factory _OrderDetailProduct(
      {required final String id,
      required final String product_id,
      required final String order_shipping_id,
      required final int qty,
      required final String price,
      required final int total,
      required final String created_at,
      required final String? updated_at,
      required final String order_id,
      required final String seller_id,
      required final String title,
      required final String description,
      required final String width,
      required final String length,
      required final String height,
      required final String weight,
      required final int sku,
      required final String? deleted_at,
      required final String user_id,
      required final String category_id,
      required final String condition_id,
      required final String brand_id,
      required final String material_id,
      required final String shipping_id,
      required final String from_address_id,
      required final String to_address_id,
      required final String status,
      required final List<String> product_image}) = _$OrderDetailProductImpl;

  factory _OrderDetailProduct.fromJson(Map<String, dynamic> json) =
      _$OrderDetailProductImpl.fromJson;

  @override
  String get id;
  @override
  String get product_id;
  @override
  String get order_shipping_id;
  @override
  int get qty;
  @override
  String get price;
  @override
  int get total;
  @override
  String get created_at;
  @override
  String? get updated_at;
  @override
  String get order_id;
  @override
  String get seller_id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get width;
  @override
  String get length;
  @override
  String get height;
  @override
  String get weight;
  @override
  int get sku;
  @override
  String? get deleted_at;
  @override
  String get user_id;
  @override
  String get category_id;
  @override
  String get condition_id;
  @override
  String get brand_id;
  @override
  String get material_id;
  @override
  String get shipping_id;
  @override
  String get from_address_id;
  @override
  String get to_address_id;
  @override
  String get status;
  @override
  List<String> get product_image;
  @override
  @JsonKey(ignore: true)
  _$$OrderDetailProductImplCopyWith<_$OrderDetailProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
