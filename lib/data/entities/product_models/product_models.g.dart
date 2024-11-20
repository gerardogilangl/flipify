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
      status: fields[0] as bool,
      message: fields[1] as String,
      result: (fields[2] as List).cast<ProductData>(),
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductModelsImpl obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.status)
      ..writeByte(1)
      ..write(obj.message)
      ..writeByte(2)
      ..write(obj.result);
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
      id: fields[0] as String,
      categoryId: fields[1] as String,
      title: fields[2] as String,
      description: fields[3] as String,
      price: fields[4] as String,
      width: fields[5] as String?,
      height: fields[6] as String?,
      length: fields[7] as String?,
      weight: fields[8] as String?,
      brandId: fields[9] as String?,
      materialId: fields[10] as String?,
      sku: fields[12] as int?,
      createdAt: fields[13] as String?,
      deletedAt: fields[14] as String?,
      updatedAt: fields[15] as String?,
      conditionId: fields[16] as String,
      image: (fields[17] as List).cast<String?>(),
      userId: fields[18] as String,
      categoryName: fields[19] as String?,
      conditionName: fields[20] as String?,
      conditionCode: fields[21] as String?,
      sellerFirstName: fields[22] as String?,
      sellerLastName: fields[23] as String?,
      sellerJoindate: fields[24] as String?,
      brandName: fields[25] as String?,
      materialName: fields[26] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, _$ProductDataImpl obj) {
    writer
      ..writeByte(26)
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
      ..write(obj.width)
      ..writeByte(6)
      ..write(obj.height)
      ..writeByte(7)
      ..write(obj.length)
      ..writeByte(8)
      ..write(obj.weight)
      ..writeByte(9)
      ..write(obj.brandId)
      ..writeByte(10)
      ..write(obj.materialId)
      ..writeByte(12)
      ..write(obj.sku)
      ..writeByte(13)
      ..write(obj.createdAt)
      ..writeByte(14)
      ..write(obj.deletedAt)
      ..writeByte(15)
      ..write(obj.updatedAt)
      ..writeByte(16)
      ..write(obj.conditionId)
      ..writeByte(18)
      ..write(obj.userId)
      ..writeByte(19)
      ..write(obj.categoryName)
      ..writeByte(20)
      ..write(obj.conditionName)
      ..writeByte(21)
      ..write(obj.conditionCode)
      ..writeByte(22)
      ..write(obj.sellerFirstName)
      ..writeByte(23)
      ..write(obj.sellerLastName)
      ..writeByte(24)
      ..write(obj.sellerJoindate)
      ..writeByte(25)
      ..write(obj.brandName)
      ..writeByte(26)
      ..write(obj.materialName)
      ..writeByte(17)
      ..write(obj.image);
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
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>)
          .map((e) => ProductData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ProductModelsImplToJson(_$ProductModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$ProductDataImpl _$$ProductDataImplFromJson(Map<String, dynamic> json) =>
    _$ProductDataImpl(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as String,
      width: json['width'] as String?,
      height: json['height'] as String?,
      length: json['length'] as String?,
      weight: json['weight'] as String?,
      brandId: json['brand_id'] as String?,
      materialId: json['material_id'] as String?,
      sku: (json['sku'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      deletedAt: json['deleted_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      conditionId: json['condition_id'] as String,
      image: (json['image'] as List<dynamic>).map((e) => e as String?).toList(),
      userId: json['user_id'] as String,
      categoryName: json['category_name'] as String?,
      conditionName: json['condition_name'] as String?,
      conditionCode: json['condition_code'] as String?,
      sellerFirstName: json['seller_firstname'] as String?,
      sellerLastName: json['seller_lastname'] as String?,
      sellerJoindate: json['seller_joindate'] as String?,
      brandName: json['brand_name'] as String?,
      materialName: json['material_name'] as String?,
    );

Map<String, dynamic> _$$ProductDataImplToJson(_$ProductDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'width': instance.width,
      'height': instance.height,
      'length': instance.length,
      'weight': instance.weight,
      'brand_id': instance.brandId,
      'material_id': instance.materialId,
      'sku': instance.sku,
      'created_at': instance.createdAt,
      'deleted_at': instance.deletedAt,
      'updated_at': instance.updatedAt,
      'condition_id': instance.conditionId,
      'image': instance.image,
      'user_id': instance.userId,
      'category_name': instance.categoryName,
      'condition_name': instance.conditionName,
      'condition_code': instance.conditionCode,
      'seller_firstname': instance.sellerFirstName,
      'seller_lastname': instance.sellerLastName,
      'seller_joindate': instance.sellerJoindate,
      'brand_name': instance.brandName,
      'material_name': instance.materialName,
    };
