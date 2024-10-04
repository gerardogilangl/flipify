// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_models.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductModelsImplAdapter extends TypeAdapter<_$ProductModelsImpl> {
  @override
  final int typeId = 1;

  @override
  _$ProductModelsImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ProductModelsImpl(
      products: (fields[0] as List).cast<ProductData>(),
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductModelsImpl obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.products);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductModelsImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductDataImplAdapter extends TypeAdapter<_$ProductDataImpl> {
  @override
  final int typeId = 2;

  @override
  _$ProductDataImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ProductDataImpl(
      id: fields[0] as int,
      categoryId: fields[1] as int?,
      title: fields[2] as String,
      description: fields[3] as String,
      price: fields[4] as String,
      dimensionWidth: fields[5] as num,
      dimensionHeight: fields[6] as num,
      dimensionLength: fields[7] as num,
      dimensionWeight: fields[8] as num,
      brand: fields[9] as String,
      material: fields[10] as String,
      stock: fields[11] as int,
      sku: fields[12] as String,
      tags: (fields[13] as List).cast<String>(),
      condition: fields[14] as String,
      seller: fields[15] as ProductSeller,
      createdAt: fields[16] as String,
      images: (fields[17] as List).cast<ProductImage>(),
      priceDeal: fields[18] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductDataImpl obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.categoryId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.price)
      ..writeByte(5)
      ..write(obj.dimensionWidth)
      ..writeByte(6)
      ..write(obj.dimensionHeight)
      ..writeByte(7)
      ..write(obj.dimensionLength)
      ..writeByte(8)
      ..write(obj.dimensionWeight)
      ..writeByte(9)
      ..write(obj.brand)
      ..writeByte(10)
      ..write(obj.material)
      ..writeByte(11)
      ..write(obj.stock)
      ..writeByte(12)
      ..write(obj.sku)
      ..writeByte(14)
      ..write(obj.condition)
      ..writeByte(15)
      ..write(obj.seller)
      ..writeByte(16)
      ..write(obj.createdAt)
      ..writeByte(18)
      ..write(obj.priceDeal)
      ..writeByte(13)
      ..write(obj.tags)
      ..writeByte(17)
      ..write(obj.images);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductDataImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductImageImplAdapter extends TypeAdapter<_$ProductImageImpl> {
  @override
  final int typeId = 3;

  @override
  _$ProductImageImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ProductImageImpl(
      id: fields[0] as int,
      image: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductImageImpl obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductImageImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductSellerImplAdapter extends TypeAdapter<_$ProductSellerImpl> {
  @override
  final int typeId = 4;

  @override
  _$ProductSellerImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$ProductSellerImpl(
      sellerPid: fields[0] as String,
      firstName: fields[1] as String,
      lastName: fields[2] as String,
      joinedDate: fields[3] as String,
      location: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductSellerImpl obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.sellerPid)
      ..writeByte(1)
      ..write(obj.firstName)
      ..writeByte(2)
      ..write(obj.lastName)
      ..writeByte(3)
      ..write(obj.joinedDate)
      ..writeByte(4)
      ..write(obj.location);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductSellerImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductModelsImpl _$$ProductModelsImplFromJson(Map<String, dynamic> json) =>
    _$ProductModelsImpl(
      products: (json['products'] as List<dynamic>)
          .map((e) => ProductData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ProductModelsImplToJson(_$ProductModelsImpl instance) =>
    <String, dynamic>{
      'products': instance.products,
    };

_$ProductDataImpl _$$ProductDataImplFromJson(Map<String, dynamic> json) =>
    _$ProductDataImpl(
      id: (json['id'] as num).toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as String,
      dimensionWidth: json['dimension_width'] as num,
      dimensionHeight: json['dimension_height'] as num,
      dimensionLength: json['dimension_length'] as num,
      dimensionWeight: json['dimension_weight'] as num,
      brand: json['brand'] as String,
      material: json['material'] as String,
      stock: (json['stock'] as num).toInt(),
      sku: json['sku'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      condition: json['condition'] as String,
      seller: ProductSeller.fromJson(json['seller'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
      images: (json['images'] as List<dynamic>)
          .map((e) => ProductImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      priceDeal: json['price_deal'] as String?,
    );

Map<String, dynamic> _$$ProductDataImplToJson(_$ProductDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'dimension_width': instance.dimensionWidth,
      'dimension_height': instance.dimensionHeight,
      'dimension_length': instance.dimensionLength,
      'dimension_weight': instance.dimensionWeight,
      'brand': instance.brand,
      'material': instance.material,
      'stock': instance.stock,
      'sku': instance.sku,
      'tags': instance.tags,
      'condition': instance.condition,
      'seller': instance.seller,
      'created_at': instance.createdAt,
      'images': instance.images,
      'price_deal': instance.priceDeal,
    };

_$ProductImageImpl _$$ProductImageImplFromJson(Map<String, dynamic> json) =>
    _$ProductImageImpl(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String,
    );

Map<String, dynamic> _$$ProductImageImplToJson(_$ProductImageImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
    };

_$ProductSellerImpl _$$ProductSellerImplFromJson(Map<String, dynamic> json) =>
    _$ProductSellerImpl(
      sellerPid: json['pid'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      joinedDate: json['joined_date'] as String,
      location: json['location'] as String?,
    );

Map<String, dynamic> _$$ProductSellerImplToJson(_$ProductSellerImpl instance) =>
    <String, dynamic>{
      'pid': instance.sellerPid,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'joined_date': instance.joinedDate,
      'location': instance.location,
    };
