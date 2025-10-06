// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_meta_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_UserMetaModel _$$_UserMetaModelFromJson(Map<String, dynamic> json) =>
    _$_UserMetaModel(
      status: json['status'] as int?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$_UserMetaModelToJson(_$_UserMetaModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };
