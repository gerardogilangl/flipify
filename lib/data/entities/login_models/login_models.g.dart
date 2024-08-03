// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_models.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LoginModelsImplAdapter extends TypeAdapter<_$LoginModelsImpl> {
  @override
  final int typeId = 0;

  @override
  _$LoginModelsImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$LoginModelsImpl(
      email: fields[0] as String,
      firstName: fields[1] as String,
      lastName: fields[2] as String,
      isVerified: fields[3] as bool,
      pid: fields[4] as String,
      token: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$LoginModelsImpl obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.email)
      ..writeByte(1)
      ..write(obj.firstName)
      ..writeByte(2)
      ..write(obj.lastName)
      ..writeByte(3)
      ..write(obj.isVerified)
      ..writeByte(4)
      ..write(obj.pid)
      ..writeByte(5)
      ..write(obj.token);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginModelsImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginModelsImpl _$$LoginModelsImplFromJson(Map<String, dynamic> json) =>
    _$LoginModelsImpl(
      email: json['email'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      isVerified: json['is_verified'] as bool,
      pid: json['pid'] as String,
      token: json['token'] as String,
    );

Map<String, dynamic> _$$LoginModelsImplToJson(_$LoginModelsImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'is_verified': instance.isVerified,
      'pid': instance.pid,
      'token': instance.token,
    };
