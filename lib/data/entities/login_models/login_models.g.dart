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
      status: fields[0] as bool,
      message: fields[1] as String,
      token: fields[2] as String,
      user: fields[3] as LoginUserData,
    );
  }

  @override
  void write(BinaryWriter writer, _$LoginModelsImpl obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.status)
      ..writeByte(1)
      ..write(obj.message)
      ..writeByte(2)
      ..write(obj.token)
      ..writeByte(3)
      ..write(obj.user);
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

class LoginUserDataImplAdapter extends TypeAdapter<_$LoginUserDataImpl> {
  @override
  final int typeId = 1;

  @override
  _$LoginUserDataImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$LoginUserDataImpl(
      firstName: fields[0] as String,
      lastName: fields[1] as String,
      isVerified: fields[2] as bool,
      username: fields[3] as String,
      email: fields[4] as String,
      id: fields[5] as String,
      profilePicture: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$LoginUserDataImpl obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.firstName)
      ..writeByte(1)
      ..write(obj.lastName)
      ..writeByte(2)
      ..write(obj.isVerified)
      ..writeByte(3)
      ..write(obj.username)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.id)
      ..writeByte(6)
      ..write(obj.profilePicture);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginUserDataImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginModelsImpl _$$LoginModelsImplFromJson(Map<String, dynamic> json) =>
    _$LoginModelsImpl(
      status: json['status'] as bool,
      message: json['message'] as String,
      token: json['token'] as String,
      user: LoginUserData.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LoginModelsImplToJson(_$LoginModelsImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'token': instance.token,
      'user': instance.user,
    };

_$LoginUserDataImpl _$$LoginUserDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginUserDataImpl(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      isVerified: json['is_verified'] as bool,
      username: json['username'] as String,
      email: json['email'] as String,
      id: json['id'] as String,
      profilePicture: json['profile_picture'] as String,
    );

Map<String, dynamic> _$$LoginUserDataImplToJson(_$LoginUserDataImpl instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'is_verified': instance.isVerified,
      'username': instance.username,
      'email': instance.email,
      'id': instance.id,
      'profile_picture': instance.profilePicture,
    };
