import 'package:freezed_annotation/freezed_annotation.dart';

import 'notifications.dart';

part 'data.freezed.dart';
part 'data.g.dart';

@freezed
abstract class Data with _$Data {
  factory Data({
    String? mobileNumber,
    String? countryCode,
    bool? isTopUpDone,
    @Default(DeviceAuthStatus.notSet) DeviceAuthStatus deviceAuthStatus,
    bool? isPasswordEnabled,
    bool? isBankLinked,
    bool? isKycDone,
    bool? isKybDone,
    dynamic weavrClientId,
    bool? isWalletCreated,
    bool? isSetupComplete,
    bool? isPaymentAccountEnabled,
    bool? isPaymentAccountCreated,
    bool? isPaymentCardCreated,
    Notifications? notifications,
    String? email,
    @Default(UserType.root) UserType userType,
    @Default(false) bool isMobileNumberVerified,
    @Default(false) bool isEmailVerified,
    @Default(false) bool isNotificationSet,
    @Default(false) bool isCardPersonalised,
    @Default(false) bool isPersonalisationDone,
    @Default(false) bool isObDataSynced,
    @Default(false) bool isObDataAuthorisationSuccess,
    @JsonKey(name: 'IsTopUpSkipped') bool? isTopUpSkipped,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

enum DeviceAuthStatus {
  @JsonValue('not-set')
  notSet,
  @JsonValue('on')
  on,
  @JsonValue('off')
  off,
  @JsonValue('skip')
  skip,
}

enum UserType {
  @JsonValue('authorised')
  authorised,
  @JsonValue('root')
  root,
  @JsonValue('base')
  base,
}
