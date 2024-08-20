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
      category: fields[1] as String,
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
      createdAt: fields[15] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductDataImpl obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.category)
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
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.tags);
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
      category: json['category'] as String,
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
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$$ProductDataImplToJson(_$ProductDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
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
      'created_at': instance.createdAt,
    };
