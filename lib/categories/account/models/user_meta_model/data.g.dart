// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_Data _$$_DataFromJson(Map<String, dynamic> json) => _$_Data(
      mobileNumber: json['mobileNumber'] as String?,
      countryCode: json['countryCode'] as String?,
      isTopUpDone: json['isTopUpDone'] as bool?,
      deviceAuthStatus: $enumDecodeNullable(
              _$DeviceAuthStatusEnumMap, json['deviceAuthStatus']) ??
          DeviceAuthStatus.notSet,
      isPasswordEnabled: json['isPasswordEnabled'] as bool?,
      isBankLinked: json['isBankLinked'] as bool?,
      isKycDone: json['isKycDone'] as bool?,
      isKybDone: json['isKybDone'] as bool?,
      weavrClientId: json['weavrClientId'],
      isWalletCreated: json['isWalletCreated'] as bool?,
      isSetupComplete: json['isSetupComplete'] as bool?,
      isPaymentAccountEnabled: json['isPaymentAccountEnabled'] as bool?,
      isPaymentAccountCreated: json['isPaymentAccountCreated'] as bool?,
      isPaymentCardCreated: json['isPaymentCardCreated'] as bool?,
      notifications: json['notifications'] == null
          ? null
          : Notifications.fromJson(
              json['notifications'] as Map<String, dynamic>),
      email: json['email'] as String?,
      userType: $enumDecodeNullable(_$UserTypeEnumMap, json['userType']) ??
          UserType.root,
      isMobileNumberVerified: json['isMobileNumberVerified'] as bool? ?? false,
      isEmailVerified: json['isEmailVerified'] as bool? ?? false,
      isNotificationSet: json['isNotificationSet'] as bool? ?? false,
      isCardPersonalised: json['isCardPersonalised'] as bool? ?? false,
      isPersonalisationDone: json['isPersonalisationDone'] as bool? ?? false,
      isObDataSynced: json['isObDataSynced'] as bool? ?? false,
      isObDataAuthorisationSuccess:
          json['isObDataAuthorisationSuccess'] as bool? ?? false,
      isTopUpSkipped: json['IsTopUpSkipped'] as bool?,
    );

Map<String, dynamic> _$$_DataToJson(_$_Data instance) => <String, dynamic>{
      'mobileNumber': instance.mobileNumber,
      'countryCode': instance.countryCode,
      'isTopUpDone': instance.isTopUpDone,
      'deviceAuthStatus': _$DeviceAuthStatusEnumMap[instance.deviceAuthStatus]!,
      'isPasswordEnabled': instance.isPasswordEnabled,
      'isBankLinked': instance.isBankLinked,
      'isKycDone': instance.isKycDone,
      'isKybDone': instance.isKybDone,
      'weavrClientId': instance.weavrClientId,
      'isWalletCreated': instance.isWalletCreated,
      'isSetupComplete': instance.isSetupComplete,
      'isPaymentAccountEnabled': instance.isPaymentAccountEnabled,
      'isPaymentAccountCreated': instance.isPaymentAccountCreated,
      'isPaymentCardCreated': instance.isPaymentCardCreated,
      'notifications': instance.notifications,
      'email': instance.email,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'isMobileNumberVerified': instance.isMobileNumberVerified,
      'isEmailVerified': instance.isEmailVerified,
      'isNotificationSet': instance.isNotificationSet,
      'isCardPersonalised': instance.isCardPersonalised,
      'isPersonalisationDone': instance.isPersonalisationDone,
      'isObDataSynced': instance.isObDataSynced,
      'isObDataAuthorisationSuccess': instance.isObDataAuthorisationSuccess,
      'IsTopUpSkipped': instance.isTopUpSkipped,
    };

const _$DeviceAuthStatusEnumMap = {
  DeviceAuthStatus.notSet: 'not-set',
  DeviceAuthStatus.on: 'on',
  DeviceAuthStatus.off: 'off',
  DeviceAuthStatus.skip: 'skip',
};

const _$UserTypeEnumMap = {
  UserType.authorised: 'authorised',
  UserType.root: 'root',
  UserType.base: 'base',
};
