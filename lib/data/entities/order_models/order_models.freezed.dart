// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OrderModels _$OrderModelsFromJson(Map<String, dynamic> json) {
  return _OrderModels.fromJson(json);
}

/// @nodoc
mixin _$OrderModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<OrderResult> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderModelsCopyWith<OrderModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderModelsCopyWith<$Res> {
  factory $OrderModelsCopyWith(
          OrderModels value, $Res Function(OrderModels) then) =
      _$OrderModelsCopyWithImpl<$Res, OrderModels>;
  @useResult
  $Res call({bool status, String message, List<OrderResult> result});
}

/// @nodoc
class _$OrderModelsCopyWithImpl<$Res, $Val extends OrderModels>
    implements $OrderModelsCopyWith<$Res> {
  _$OrderModelsCopyWithImpl(this._value, this._then);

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
              as List<OrderResult>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderModelsImplCopyWith<$Res>
    implements $OrderModelsCopyWith<$Res> {
  factory _$$OrderModelsImplCopyWith(
          _$OrderModelsImpl value, $Res Function(_$OrderModelsImpl) then) =
      __$$OrderModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<OrderResult> result});
}

/// @nodoc
class __$$OrderModelsImplCopyWithImpl<$Res>
    extends _$OrderModelsCopyWithImpl<$Res, _$OrderModelsImpl>
    implements _$$OrderModelsImplCopyWith<$Res> {
  __$$OrderModelsImplCopyWithImpl(
      _$OrderModelsImpl _value, $Res Function(_$OrderModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$OrderModelsImpl(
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
              as List<OrderResult>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderModelsImpl implements _OrderModels {
  _$OrderModelsImpl(
      {required this.status,
      required this.message,
      required final List<OrderResult> result})
      : _result = result;

  factory _$OrderModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<OrderResult> _result;
  @override
  List<OrderResult> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'OrderModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderModelsImpl &&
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
  _$$OrderModelsImplCopyWith<_$OrderModelsImpl> get copyWith =>
      __$$OrderModelsImplCopyWithImpl<_$OrderModelsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderModelsImplToJson(
      this,
    );
  }
}

abstract class _OrderModels implements OrderModels {
  factory _OrderModels(
      {required final bool status,
      required final String message,
      required final List<OrderResult> result}) = _$OrderModelsImpl;

  factory _OrderModels.fromJson(Map<String, dynamic> json) =
      _$OrderModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<OrderResult> get result;
  @override
  @JsonKey(ignore: true)
  _$$OrderModelsImplCopyWith<_$OrderModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderResult _$OrderResultFromJson(Map<String, dynamic> json) {
  return _OrderResult.fromJson(json);
}

/// @nodoc
mixin _$OrderResult {
  OrderData get order => throw _privateConstructorUsedError;
  List<OrderProduct> get product => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderResultCopyWith<OrderResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderResultCopyWith<$Res> {
  factory $OrderResultCopyWith(
          OrderResult value, $Res Function(OrderResult) then) =
      _$OrderResultCopyWithImpl<$Res, OrderResult>;
  @useResult
  $Res call({OrderData order, List<OrderProduct> product});

  $OrderDataCopyWith<$Res> get order;
}

/// @nodoc
class _$OrderResultCopyWithImpl<$Res, $Val extends OrderResult>
    implements $OrderResultCopyWith<$Res> {
  _$OrderResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? product = null,
  }) {
    return _then(_value.copyWith(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as OrderData,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as List<OrderProduct>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OrderDataCopyWith<$Res> get order {
    return $OrderDataCopyWith<$Res>(_value.order, (value) {
      return _then(_value.copyWith(order: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderResultImplCopyWith<$Res>
    implements $OrderResultCopyWith<$Res> {
  factory _$$OrderResultImplCopyWith(
          _$OrderResultImpl value, $Res Function(_$OrderResultImpl) then) =
      __$$OrderResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OrderData order, List<OrderProduct> product});

  @override
  $OrderDataCopyWith<$Res> get order;
}

/// @nodoc
class __$$OrderResultImplCopyWithImpl<$Res>
    extends _$OrderResultCopyWithImpl<$Res, _$OrderResultImpl>
    implements _$$OrderResultImplCopyWith<$Res> {
  __$$OrderResultImplCopyWithImpl(
      _$OrderResultImpl _value, $Res Function(_$OrderResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? product = null,
  }) {
    return _then(_$OrderResultImpl(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as OrderData,
      product: null == product
          ? _value._product
          : product // ignore: cast_nullable_to_non_nullable
              as List<OrderProduct>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderResultImpl implements _OrderResult {
  _$OrderResultImpl(
      {required this.order, required final List<OrderProduct> product})
      : _product = product;

  factory _$OrderResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderResultImplFromJson(json);

  @override
  final OrderData order;
  final List<OrderProduct> _product;
  @override
  List<OrderProduct> get product {
    if (_product is EqualUnmodifiableListView) return _product;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_product);
  }

  @override
  String toString() {
    return 'OrderResult(order: $order, product: $product)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderResultImpl &&
            (identical(other.order, order) || other.order == order) &&
            const DeepCollectionEquality().equals(other._product, _product));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, order, const DeepCollectionEquality().hash(_product));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderResultImplCopyWith<_$OrderResultImpl> get copyWith =>
      __$$OrderResultImplCopyWithImpl<_$OrderResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderResultImplToJson(
      this,
    );
  }
}

abstract class _OrderResult implements OrderResult {
  factory _OrderResult(
      {required final OrderData order,
      required final List<OrderProduct> product}) = _$OrderResultImpl;

  factory _OrderResult.fromJson(Map<String, dynamic> json) =
      _$OrderResultImpl.fromJson;

  @override
  OrderData get order;
  @override
  List<OrderProduct> get product;
  @override
  @JsonKey(ignore: true)
  _$$OrderResultImplCopyWith<_$OrderResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderData _$OrderDataFromJson(Map<String, dynamic> json) {
  return _OrderData.fromJson(json);
}

/// @nodoc
mixin _$OrderData {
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
  $OrderDataCopyWith<OrderData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDataCopyWith<$Res> {
  factory $OrderDataCopyWith(OrderData value, $Res Function(OrderData) then) =
      _$OrderDataCopyWithImpl<$Res, OrderData>;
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
class _$OrderDataCopyWithImpl<$Res, $Val extends OrderData>
    implements $OrderDataCopyWith<$Res> {
  _$OrderDataCopyWithImpl(this._value, this._then);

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
abstract class _$$OrderDataImplCopyWith<$Res>
    implements $OrderDataCopyWith<$Res> {
  factory _$$OrderDataImplCopyWith(
          _$OrderDataImpl value, $Res Function(_$OrderDataImpl) then) =
      __$$OrderDataImplCopyWithImpl<$Res>;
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
class __$$OrderDataImplCopyWithImpl<$Res>
    extends _$OrderDataCopyWithImpl<$Res, _$OrderDataImpl>
    implements _$$OrderDataImplCopyWith<$Res> {
  __$$OrderDataImplCopyWithImpl(
      _$OrderDataImpl _value, $Res Function(_$OrderDataImpl) _then)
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
    return _then(_$OrderDataImpl(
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
class _$OrderDataImpl implements _OrderData {
  _$OrderDataImpl(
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

  factory _$OrderDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDataImplFromJson(json);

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
    return 'OrderData(id: $id, user_id: $user_id, order_date: $order_date, status: $status, subtotal: $subtotal, payment_method: $payment_method, address_id: $address_id, delivery_type: $delivery_type, created_at: $created_at, updated_at: $updated_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDataImpl &&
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
  _$$OrderDataImplCopyWith<_$OrderDataImpl> get copyWith =>
      __$$OrderDataImplCopyWithImpl<_$OrderDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDataImplToJson(
      this,
    );
  }
}

abstract class _OrderData implements OrderData {
  factory _OrderData(
      {required final String id,
      required final String user_id,
      required final String order_date,
      required final String status,
      required final String subtotal,
      required final String payment_method,
      required final String address_id,
      required final String delivery_type,
      required final String created_at,
      required final String? updated_at}) = _$OrderDataImpl;

  factory _OrderData.fromJson(Map<String, dynamic> json) =
      _$OrderDataImpl.fromJson;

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
  _$$OrderDataImplCopyWith<_$OrderDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OrderProduct _$OrderProductFromJson(Map<String, dynamic> json) {
  return _OrderProduct.fromJson(json);
}

/// @nodoc
mixin _$OrderProduct {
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
  List<String> get product_image => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OrderProductCopyWith<OrderProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderProductCopyWith<$Res> {
  factory $OrderProductCopyWith(
          OrderProduct value, $Res Function(OrderProduct) then) =
      _$OrderProductCopyWithImpl<$Res, OrderProduct>;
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
      List<String> product_image});
}

/// @nodoc
class _$OrderProductCopyWithImpl<$Res, $Val extends OrderProduct>
    implements $OrderProductCopyWith<$Res> {
  _$OrderProductCopyWithImpl(this._value, this._then);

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
      product_image: null == product_image
          ? _value.product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderProductImplCopyWith<$Res>
    implements $OrderProductCopyWith<$Res> {
  factory _$$OrderProductImplCopyWith(
          _$OrderProductImpl value, $Res Function(_$OrderProductImpl) then) =
      __$$OrderProductImplCopyWithImpl<$Res>;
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
      List<String> product_image});
}

/// @nodoc
class __$$OrderProductImplCopyWithImpl<$Res>
    extends _$OrderProductCopyWithImpl<$Res, _$OrderProductImpl>
    implements _$$OrderProductImplCopyWith<$Res> {
  __$$OrderProductImplCopyWithImpl(
      _$OrderProductImpl _value, $Res Function(_$OrderProductImpl) _then)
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
    Object? product_image = null,
  }) {
    return _then(_$OrderProductImpl(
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
      product_image: null == product_image
          ? _value._product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderProductImpl implements _OrderProduct {
  _$OrderProductImpl(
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
      required final List<String> product_image})
      : _product_image = product_image;

  factory _$OrderProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderProductImplFromJson(json);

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
  final List<String> _product_image;
  @override
  List<String> get product_image {
    if (_product_image is EqualUnmodifiableListView) return _product_image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_product_image);
  }

  @override
  String toString() {
    return 'OrderProduct(id: $id, product_id: $product_id, order_shipping_id: $order_shipping_id, qty: $qty, price: $price, total: $total, created_at: $created_at, updated_at: $updated_at, order_id: $order_id, seller_id: $seller_id, title: $title, description: $description, width: $width, length: $length, height: $height, weight: $weight, sku: $sku, deleted_at: $deleted_at, user_id: $user_id, category_id: $category_id, condition_id: $condition_id, brand_id: $brand_id, material_id: $material_id, product_image: $product_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderProductImpl &&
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
        const DeepCollectionEquality().hash(_product_image)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderProductImplCopyWith<_$OrderProductImpl> get copyWith =>
      __$$OrderProductImplCopyWithImpl<_$OrderProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderProductImplToJson(
      this,
    );
  }
}

abstract class _OrderProduct implements OrderProduct {
  factory _OrderProduct(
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
      required final List<String> product_image}) = _$OrderProductImpl;

  factory _OrderProduct.fromJson(Map<String, dynamic> json) =
      _$OrderProductImpl.fromJson;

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
  List<String> get product_image;
  @override
  @JsonKey(ignore: true)
  _$$OrderProductImplCopyWith<_$OrderProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
