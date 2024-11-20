// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'condition_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConditionModelsImpl _$$ConditionModelsImplFromJson(
        Map<String, dynamic> json) =>
    _$ConditionModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      result: (json['result'] as List<dynamic>)
          .map((e) => ConditionData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ConditionModelsImplToJson(
        _$ConditionModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'result': instance.result,
    };

_$ConditionDataImpl _$$ConditionDataImplFromJson(Map<String, dynamic> json) =>
    _$ConditionDataImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$ConditionDataImplToJson(_$ConditionDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'code': instance.code,
    };
