// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'seller_order_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SellerOrderModels _$SellerOrderModelsFromJson(Map<String, dynamic> json) {
  return _SellerOrderModels.fromJson(json);
}

/// @nodoc
mixin _$SellerOrderModels {
  bool get status => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<SellerOrderResult> get result => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SellerOrderModelsCopyWith<SellerOrderModels> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SellerOrderModelsCopyWith<$Res> {
  factory $SellerOrderModelsCopyWith(
          SellerOrderModels value, $Res Function(SellerOrderModels) then) =
      _$SellerOrderModelsCopyWithImpl<$Res, SellerOrderModels>;
  @useResult
  $Res call({bool status, String message, List<SellerOrderResult> result});
}

/// @nodoc
class _$SellerOrderModelsCopyWithImpl<$Res, $Val extends SellerOrderModels>
    implements $SellerOrderModelsCopyWith<$Res> {
  _$SellerOrderModelsCopyWithImpl(this._value, this._then);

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
              as List<SellerOrderResult>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SellerOrderModelsImplCopyWith<$Res>
    implements $SellerOrderModelsCopyWith<$Res> {
  factory _$$SellerOrderModelsImplCopyWith(_$SellerOrderModelsImpl value,
          $Res Function(_$SellerOrderModelsImpl) then) =
      __$$SellerOrderModelsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool status, String message, List<SellerOrderResult> result});
}

/// @nodoc
class __$$SellerOrderModelsImplCopyWithImpl<$Res>
    extends _$SellerOrderModelsCopyWithImpl<$Res, _$SellerOrderModelsImpl>
    implements _$$SellerOrderModelsImplCopyWith<$Res> {
  __$$SellerOrderModelsImplCopyWithImpl(_$SellerOrderModelsImpl _value,
      $Res Function(_$SellerOrderModelsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? result = null,
  }) {
    return _then(_$SellerOrderModelsImpl(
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
              as List<SellerOrderResult>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SellerOrderModelsImpl implements _SellerOrderModels {
  _$SellerOrderModelsImpl(
      {required this.status,
      required this.message,
      required final List<SellerOrderResult> result})
      : _result = result;

  factory _$SellerOrderModelsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SellerOrderModelsImplFromJson(json);

  @override
  final bool status;
  @override
  final String message;
  final List<SellerOrderResult> _result;
  @override
  List<SellerOrderResult> get result {
    if (_result is EqualUnmodifiableListView) return _result;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_result);
  }

  @override
  String toString() {
    return 'SellerOrderModels(status: $status, message: $message, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SellerOrderModelsImpl &&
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
  _$$SellerOrderModelsImplCopyWith<_$SellerOrderModelsImpl> get copyWith =>
      __$$SellerOrderModelsImplCopyWithImpl<_$SellerOrderModelsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SellerOrderModelsImplToJson(
      this,
    );
  }
}

abstract class _SellerOrderModels implements SellerOrderModels {
  factory _SellerOrderModels(
      {required final bool status,
      required final String message,
      required final List<SellerOrderResult> result}) = _$SellerOrderModelsImpl;

  factory _SellerOrderModels.fromJson(Map<String, dynamic> json) =
      _$SellerOrderModelsImpl.fromJson;

  @override
  bool get status;
  @override
  String get message;
  @override
  List<SellerOrderResult> get result;
  @override
  @JsonKey(ignore: true)
  _$$SellerOrderModelsImplCopyWith<_$SellerOrderModelsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SellerOrderResult _$SellerOrderResultFromJson(Map<String, dynamic> json) {
  return _SellerOrderResult.fromJson(json);
}

/// @nodoc
mixin _$SellerOrderResult {
  SellerOrderUser get buyer => throw _privateConstructorUsedError;
  SellerOrderData get order => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SellerOrderResultCopyWith<SellerOrderResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SellerOrderResultCopyWith<$Res> {
  factory $SellerOrderResultCopyWith(
          SellerOrderResult value, $Res Function(SellerOrderResult) then) =
      _$SellerOrderResultCopyWithImpl<$Res, SellerOrderResult>;
  @useResult
  $Res call({SellerOrderUser buyer, SellerOrderData order});

  $SellerOrderUserCopyWith<$Res> get buyer;
  $SellerOrderDataCopyWith<$Res> get order;
}

/// @nodoc
class _$SellerOrderResultCopyWithImpl<$Res, $Val extends SellerOrderResult>
    implements $SellerOrderResultCopyWith<$Res> {
  _$SellerOrderResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? buyer = null,
    Object? order = null,
  }) {
    return _then(_value.copyWith(
      buyer: null == buyer
          ? _value.buyer
          : buyer // ignore: cast_nullable_to_non_nullable
              as SellerOrderUser,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as SellerOrderData,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SellerOrderUserCopyWith<$Res> get buyer {
    return $SellerOrderUserCopyWith<$Res>(_value.buyer, (value) {
      return _then(_value.copyWith(buyer: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $SellerOrderDataCopyWith<$Res> get order {
    return $SellerOrderDataCopyWith<$Res>(_value.order, (value) {
      return _then(_value.copyWith(order: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SellerOrderResultImplCopyWith<$Res>
    implements $SellerOrderResultCopyWith<$Res> {
  factory _$$SellerOrderResultImplCopyWith(_$SellerOrderResultImpl value,
          $Res Function(_$SellerOrderResultImpl) then) =
      __$$SellerOrderResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({SellerOrderUser buyer, SellerOrderData order});

  @override
  $SellerOrderUserCopyWith<$Res> get buyer;
  @override
  $SellerOrderDataCopyWith<$Res> get order;
}

/// @nodoc
class __$$SellerOrderResultImplCopyWithImpl<$Res>
    extends _$SellerOrderResultCopyWithImpl<$Res, _$SellerOrderResultImpl>
    implements _$$SellerOrderResultImplCopyWith<$Res> {
  __$$SellerOrderResultImplCopyWithImpl(_$SellerOrderResultImpl _value,
      $Res Function(_$SellerOrderResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? buyer = null,
    Object? order = null,
  }) {
    return _then(_$SellerOrderResultImpl(
      buyer: null == buyer
          ? _value.buyer
          : buyer // ignore: cast_nullable_to_non_nullable
              as SellerOrderUser,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as SellerOrderData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SellerOrderResultImpl implements _SellerOrderResult {
  _$SellerOrderResultImpl({required this.buyer, required this.order});

  factory _$SellerOrderResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SellerOrderResultImplFromJson(json);

  @override
  final SellerOrderUser buyer;
  @override
  final SellerOrderData order;

  @override
  String toString() {
    return 'SellerOrderResult(buyer: $buyer, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SellerOrderResultImpl &&
            (identical(other.buyer, buyer) || other.buyer == buyer) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, buyer, order);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SellerOrderResultImplCopyWith<_$SellerOrderResultImpl> get copyWith =>
      __$$SellerOrderResultImplCopyWithImpl<_$SellerOrderResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SellerOrderResultImplToJson(
      this,
    );
  }
}

abstract class _SellerOrderResult implements SellerOrderResult {
  factory _SellerOrderResult(
      {required final SellerOrderUser buyer,
      required final SellerOrderData order}) = _$SellerOrderResultImpl;

  factory _SellerOrderResult.fromJson(Map<String, dynamic> json) =
      _$SellerOrderResultImpl.fromJson;

  @override
  SellerOrderUser get buyer;
  @override
  SellerOrderData get order;
  @override
  @JsonKey(ignore: true)
  _$$SellerOrderResultImplCopyWith<_$SellerOrderResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SellerOrderUser _$SellerOrderUserFromJson(Map<String, dynamic> json) {
  return _SellerOrderUser.fromJson(json);
}

/// @nodoc
mixin _$SellerOrderUser {
  String get username => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get first_name => throw _privateConstructorUsedError;
  String get last_name => throw _privateConstructorUsedError;
  String get profile_picture => throw _privateConstructorUsedError;
  bool get is_verified => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SellerOrderUserCopyWith<SellerOrderUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SellerOrderUserCopyWith<$Res> {
  factory $SellerOrderUserCopyWith(
          SellerOrderUser value, $Res Function(SellerOrderUser) then) =
      _$SellerOrderUserCopyWithImpl<$Res, SellerOrderUser>;
  @useResult
  $Res call(
      {String username,
      String email,
      String first_name,
      String last_name,
      String profile_picture,
      bool is_verified,
      String created_at,
      String id});
}

/// @nodoc
class _$SellerOrderUserCopyWithImpl<$Res, $Val extends SellerOrderUser>
    implements $SellerOrderUserCopyWith<$Res> {
  _$SellerOrderUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? email = null,
    Object? first_name = null,
    Object? last_name = null,
    Object? profile_picture = null,
    Object? is_verified = null,
    Object? created_at = null,
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      first_name: null == first_name
          ? _value.first_name
          : first_name // ignore: cast_nullable_to_non_nullable
              as String,
      last_name: null == last_name
          ? _value.last_name
          : last_name // ignore: cast_nullable_to_non_nullable
              as String,
      profile_picture: null == profile_picture
          ? _value.profile_picture
          : profile_picture // ignore: cast_nullable_to_non_nullable
              as String,
      is_verified: null == is_verified
          ? _value.is_verified
          : is_verified // ignore: cast_nullable_to_non_nullable
              as bool,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SellerOrderUserImplCopyWith<$Res>
    implements $SellerOrderUserCopyWith<$Res> {
  factory _$$SellerOrderUserImplCopyWith(_$SellerOrderUserImpl value,
          $Res Function(_$SellerOrderUserImpl) then) =
      __$$SellerOrderUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String username,
      String email,
      String first_name,
      String last_name,
      String profile_picture,
      bool is_verified,
      String created_at,
      String id});
}

/// @nodoc
class __$$SellerOrderUserImplCopyWithImpl<$Res>
    extends _$SellerOrderUserCopyWithImpl<$Res, _$SellerOrderUserImpl>
    implements _$$SellerOrderUserImplCopyWith<$Res> {
  __$$SellerOrderUserImplCopyWithImpl(
      _$SellerOrderUserImpl _value, $Res Function(_$SellerOrderUserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? email = null,
    Object? first_name = null,
    Object? last_name = null,
    Object? profile_picture = null,
    Object? is_verified = null,
    Object? created_at = null,
    Object? id = null,
  }) {
    return _then(_$SellerOrderUserImpl(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      first_name: null == first_name
          ? _value.first_name
          : first_name // ignore: cast_nullable_to_non_nullable
              as String,
      last_name: null == last_name
          ? _value.last_name
          : last_name // ignore: cast_nullable_to_non_nullable
              as String,
      profile_picture: null == profile_picture
          ? _value.profile_picture
          : profile_picture // ignore: cast_nullable_to_non_nullable
              as String,
      is_verified: null == is_verified
          ? _value.is_verified
          : is_verified // ignore: cast_nullable_to_non_nullable
              as bool,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SellerOrderUserImpl implements _SellerOrderUser {
  _$SellerOrderUserImpl(
      {required this.username,
      required this.email,
      required this.first_name,
      required this.last_name,
      required this.profile_picture,
      required this.is_verified,
      required this.created_at,
      required this.id});

  factory _$SellerOrderUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$SellerOrderUserImplFromJson(json);

  @override
  final String username;
  @override
  final String email;
  @override
  final String first_name;
  @override
  final String last_name;
  @override
  final String profile_picture;
  @override
  final bool is_verified;
  @override
  final String created_at;
  @override
  final String id;

  @override
  String toString() {
    return 'SellerOrderUser(username: $username, email: $email, first_name: $first_name, last_name: $last_name, profile_picture: $profile_picture, is_verified: $is_verified, created_at: $created_at, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SellerOrderUserImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.first_name, first_name) ||
                other.first_name == first_name) &&
            (identical(other.last_name, last_name) ||
                other.last_name == last_name) &&
            (identical(other.profile_picture, profile_picture) ||
                other.profile_picture == profile_picture) &&
            (identical(other.is_verified, is_verified) ||
                other.is_verified == is_verified) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, username, email, first_name,
      last_name, profile_picture, is_verified, created_at, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SellerOrderUserImplCopyWith<_$SellerOrderUserImpl> get copyWith =>
      __$$SellerOrderUserImplCopyWithImpl<_$SellerOrderUserImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SellerOrderUserImplToJson(
      this,
    );
  }
}

abstract class _SellerOrderUser implements SellerOrderUser {
  factory _SellerOrderUser(
      {required final String username,
      required final String email,
      required final String first_name,
      required final String last_name,
      required final String profile_picture,
      required final bool is_verified,
      required final String created_at,
      required final String id}) = _$SellerOrderUserImpl;

  factory _SellerOrderUser.fromJson(Map<String, dynamic> json) =
      _$SellerOrderUserImpl.fromJson;

  @override
  String get username;
  @override
  String get email;
  @override
  String get first_name;
  @override
  String get last_name;
  @override
  String get profile_picture;
  @override
  bool get is_verified;
  @override
  String get created_at;
  @override
  String get id;
  @override
  @JsonKey(ignore: true)
  _$$SellerOrderUserImplCopyWith<_$SellerOrderUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SellerOrderData _$SellerOrderDataFromJson(Map<String, dynamic> json) {
  return _SellerOrderData.fromJson(json);
}

/// @nodoc
mixin _$SellerOrderData {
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
  String get order_date => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get subtotal => throw _privateConstructorUsedError;
  String get payment_method => throw _privateConstructorUsedError;
  String get address_id => throw _privateConstructorUsedError;
  String get delivery_type => throw _privateConstructorUsedError;
  List<String> get product_image => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SellerOrderDataCopyWith<SellerOrderData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SellerOrderDataCopyWith<$Res> {
  factory $SellerOrderDataCopyWith(
          SellerOrderData value, $Res Function(SellerOrderData) then) =
      _$SellerOrderDataCopyWithImpl<$Res, SellerOrderData>;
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
      String order_date,
      String status,
      String subtotal,
      String payment_method,
      String address_id,
      String delivery_type,
      List<String> product_image});
}

/// @nodoc
class _$SellerOrderDataCopyWithImpl<$Res, $Val extends SellerOrderData>
    implements $SellerOrderDataCopyWith<$Res> {
  _$SellerOrderDataCopyWithImpl(this._value, this._then);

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
    Object? order_date = null,
    Object? status = null,
    Object? subtotal = null,
    Object? payment_method = null,
    Object? address_id = null,
    Object? delivery_type = null,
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
      product_image: null == product_image
          ? _value.product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SellerOrderDataImplCopyWith<$Res>
    implements $SellerOrderDataCopyWith<$Res> {
  factory _$$SellerOrderDataImplCopyWith(_$SellerOrderDataImpl value,
          $Res Function(_$SellerOrderDataImpl) then) =
      __$$SellerOrderDataImplCopyWithImpl<$Res>;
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
      String order_date,
      String status,
      String subtotal,
      String payment_method,
      String address_id,
      String delivery_type,
      List<String> product_image});
}

/// @nodoc
class __$$SellerOrderDataImplCopyWithImpl<$Res>
    extends _$SellerOrderDataCopyWithImpl<$Res, _$SellerOrderDataImpl>
    implements _$$SellerOrderDataImplCopyWith<$Res> {
  __$$SellerOrderDataImplCopyWithImpl(
      _$SellerOrderDataImpl _value, $Res Function(_$SellerOrderDataImpl) _then)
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
    Object? order_date = null,
    Object? status = null,
    Object? subtotal = null,
    Object? payment_method = null,
    Object? address_id = null,
    Object? delivery_type = null,
    Object? product_image = null,
  }) {
    return _then(_$SellerOrderDataImpl(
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
      product_image: null == product_image
          ? _value._product_image
          : product_image // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SellerOrderDataImpl implements _SellerOrderData {
  _$SellerOrderDataImpl(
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
      required this.order_date,
      required this.status,
      required this.subtotal,
      required this.payment_method,
      required this.address_id,
      required this.delivery_type,
      required final List<String> product_image})
      : _product_image = product_image;

  factory _$SellerOrderDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SellerOrderDataImplFromJson(json);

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
  final List<String> _product_image;
  @override
  List<String> get product_image {
    if (_product_image is EqualUnmodifiableListView) return _product_image;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_product_image);
  }

  @override
  String toString() {
    return 'SellerOrderData(id: $id, product_id: $product_id, order_shipping_id: $order_shipping_id, qty: $qty, price: $price, total: $total, created_at: $created_at, updated_at: $updated_at, order_id: $order_id, seller_id: $seller_id, title: $title, description: $description, width: $width, length: $length, height: $height, weight: $weight, sku: $sku, deleted_at: $deleted_at, user_id: $user_id, category_id: $category_id, condition_id: $condition_id, brand_id: $brand_id, material_id: $material_id, order_date: $order_date, status: $status, subtotal: $subtotal, payment_method: $payment_method, address_id: $address_id, delivery_type: $delivery_type, product_image: $product_image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SellerOrderDataImpl &&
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
        order_date,
        status,
        subtotal,
        payment_method,
        address_id,
        delivery_type,
        const DeepCollectionEquality().hash(_product_image)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SellerOrderDataImplCopyWith<_$SellerOrderDataImpl> get copyWith =>
      __$$SellerOrderDataImplCopyWithImpl<_$SellerOrderDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SellerOrderDataImplToJson(
      this,
    );
  }
}

abstract class _SellerOrderData implements SellerOrderData {
  factory _SellerOrderData(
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
      required final String order_date,
      required final String status,
      required final String subtotal,
      required final String payment_method,
      required final String address_id,
      required final String delivery_type,
      required final List<String> product_image}) = _$SellerOrderDataImpl;

  factory _SellerOrderData.fromJson(Map<String, dynamic> json) =
      _$SellerOrderDataImpl.fromJson;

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
  List<String> get product_image;
  @override
  @JsonKey(ignore: true)
  _$$SellerOrderDataImplCopyWith<_$SellerOrderDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
