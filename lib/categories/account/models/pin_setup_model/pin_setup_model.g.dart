// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pin_setup_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_PinSetupModel _$$_PinSetupModelFromJson(Map<String, dynamic> json) =>
    _$_PinSetupModel(
      countryCode: json['countryCode'] as String? ?? AppConstants.countryCode,
      mobileNumber: json['mobileNumber'] as String?,
      pin: json['pin'] as String?,
      deviceToken: json['deviceToken'] as String?,
      deviceType: json['deviceType'] as String?,
    );

Map<String, dynamic> _$$_PinSetupModelToJson(_$_PinSetupModel instance) =>
    <String, dynamic>{
      'countryCode': instance.countryCode,
      'mobileNumber': instance.mobileNumber,
      'pin': instance.pin,
      'deviceToken': instance.deviceToken,
      'deviceType': instance.deviceType,
    };
