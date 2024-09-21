// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryModelsImpl _$$CategoryModelsImplFromJson(Map<String, dynamic> json) =>
    _$CategoryModelsImpl(
      result: (json['result'] as List<dynamic>)
          .map((e) => CategoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CategoryModelsImplToJson(
        _$CategoryModelsImpl instance) =>
    <String, dynamic>{
      'result': instance.result,
    };

_$CategoryDataImpl _$$CategoryDataImplFromJson(Map<String, dynamic> json) =>
    _$CategoryDataImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      child: (json['child'] as List<dynamic>?)
          ?.map((e) => CategoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CategoryDataImplToJson(_$CategoryDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'child': instance.child,
    };
