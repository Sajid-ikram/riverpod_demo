// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

Data _$DataFromJson(Map<String, dynamic> json) {
  return _Data.fromJson(json);
}

/// @nodoc
mixin _$Data {
  String? get mobileNumber => throw _privateConstructorUsedError;
  String? get countryCode => throw _privateConstructorUsedError;
  bool? get isTopUpDone => throw _privateConstructorUsedError;
  DeviceAuthStatus get deviceAuthStatus => throw _privateConstructorUsedError;
  bool? get isPasswordEnabled => throw _privateConstructorUsedError;
  bool? get isBankLinked => throw _privateConstructorUsedError;
  bool? get isKycDone => throw _privateConstructorUsedError;
  bool? get isKybDone => throw _privateConstructorUsedError;
  dynamic get weavrClientId => throw _privateConstructorUsedError;
  bool? get isWalletCreated => throw _privateConstructorUsedError;
  bool? get isSetupComplete => throw _privateConstructorUsedError;
  bool? get isPaymentAccountEnabled => throw _privateConstructorUsedError;
  bool? get isPaymentAccountCreated => throw _privateConstructorUsedError;
  bool? get isPaymentCardCreated => throw _privateConstructorUsedError;
  Notifications? get notifications => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;
  bool get isMobileNumberVerified => throw _privateConstructorUsedError;
  bool get isEmailVerified => throw _privateConstructorUsedError;
  bool get isNotificationSet => throw _privateConstructorUsedError;
  bool get isCardPersonalised => throw _privateConstructorUsedError;
  bool get isPersonalisationDone => throw _privateConstructorUsedError;
  bool get isObDataSynced => throw _privateConstructorUsedError;
  bool get isObDataAuthorisationSuccess => throw _privateConstructorUsedError;
  @JsonKey(name: 'IsTopUpSkipped')
  bool? get isTopUpSkipped => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DataCopyWith<Data> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) then) =
      _$DataCopyWithImpl<$Res, Data>;
  @useResult
  $Res call(
      {String? mobileNumber,
      String? countryCode,
      bool? isTopUpDone,
      DeviceAuthStatus deviceAuthStatus,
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
      UserType userType,
      bool isMobileNumberVerified,
      bool isEmailVerified,
      bool isNotificationSet,
      bool isCardPersonalised,
      bool isPersonalisationDone,
      bool isObDataSynced,
      bool isObDataAuthorisationSuccess,
      @JsonKey(name: 'IsTopUpSkipped') bool? isTopUpSkipped});

  $NotificationsCopyWith<$Res>? get notifications;
}

/// @nodoc
class _$DataCopyWithImpl<$Res, $Val extends Data>
    implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobileNumber = freezed,
    Object? countryCode = freezed,
    Object? isTopUpDone = freezed,
    Object? deviceAuthStatus = null,
    Object? isPasswordEnabled = freezed,
    Object? isBankLinked = freezed,
    Object? isKycDone = freezed,
    Object? isKybDone = freezed,
    Object? weavrClientId = freezed,
    Object? isWalletCreated = freezed,
    Object? isSetupComplete = freezed,
    Object? isPaymentAccountEnabled = freezed,
    Object? isPaymentAccountCreated = freezed,
    Object? isPaymentCardCreated = freezed,
    Object? notifications = freezed,
    Object? email = freezed,
    Object? userType = null,
    Object? isMobileNumberVerified = null,
    Object? isEmailVerified = null,
    Object? isNotificationSet = null,
    Object? isCardPersonalised = null,
    Object? isPersonalisationDone = null,
    Object? isObDataSynced = null,
    Object? isObDataAuthorisationSuccess = null,
    Object? isTopUpSkipped = freezed,
  }) {
    return _then(_value.copyWith(
      mobileNumber: freezed == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      isTopUpDone: freezed == isTopUpDone
          ? _value.isTopUpDone
          : isTopUpDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      deviceAuthStatus: null == deviceAuthStatus
          ? _value.deviceAuthStatus
          : deviceAuthStatus // ignore: cast_nullable_to_non_nullable
              as DeviceAuthStatus,
      isPasswordEnabled: freezed == isPasswordEnabled
          ? _value.isPasswordEnabled
          : isPasswordEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isBankLinked: freezed == isBankLinked
          ? _value.isBankLinked
          : isBankLinked // ignore: cast_nullable_to_non_nullable
              as bool?,
      isKycDone: freezed == isKycDone
          ? _value.isKycDone
          : isKycDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      isKybDone: freezed == isKybDone
          ? _value.isKybDone
          : isKybDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      weavrClientId: freezed == weavrClientId
          ? _value.weavrClientId
          : weavrClientId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isWalletCreated: freezed == isWalletCreated
          ? _value.isWalletCreated
          : isWalletCreated // ignore: cast_nullable_to_non_nullable
              as bool?,
      isSetupComplete: freezed == isSetupComplete
          ? _value.isSetupComplete
          : isSetupComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPaymentAccountEnabled: freezed == isPaymentAccountEnabled
          ? _value.isPaymentAccountEnabled
          : isPaymentAccountEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPaymentAccountCreated: freezed == isPaymentAccountCreated
          ? _value.isPaymentAccountCreated
          : isPaymentAccountCreated // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPaymentCardCreated: freezed == isPaymentCardCreated
          ? _value.isPaymentCardCreated
          : isPaymentCardCreated // ignore: cast_nullable_to_non_nullable
              as bool?,
      notifications: freezed == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as Notifications?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      isMobileNumberVerified: null == isMobileNumberVerified
          ? _value.isMobileNumberVerified
          : isMobileNumberVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isEmailVerified: null == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isNotificationSet: null == isNotificationSet
          ? _value.isNotificationSet
          : isNotificationSet // ignore: cast_nullable_to_non_nullable
              as bool,
      isCardPersonalised: null == isCardPersonalised
          ? _value.isCardPersonalised
          : isCardPersonalised // ignore: cast_nullable_to_non_nullable
              as bool,
      isPersonalisationDone: null == isPersonalisationDone
          ? _value.isPersonalisationDone
          : isPersonalisationDone // ignore: cast_nullable_to_non_nullable
              as bool,
      isObDataSynced: null == isObDataSynced
          ? _value.isObDataSynced
          : isObDataSynced // ignore: cast_nullable_to_non_nullable
              as bool,
      isObDataAuthorisationSuccess: null == isObDataAuthorisationSuccess
          ? _value.isObDataAuthorisationSuccess
          : isObDataAuthorisationSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isTopUpSkipped: freezed == isTopUpSkipped
          ? _value.isTopUpSkipped
          : isTopUpSkipped // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NotificationsCopyWith<$Res>? get notifications {
    if (_value.notifications == null) {
      return null;
    }

    return $NotificationsCopyWith<$Res>(_value.notifications!, (value) {
      return _then(_value.copyWith(notifications: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$_DataCopyWith<$Res> implements $DataCopyWith<$Res> {
  factory _$$_DataCopyWith(_$_Data value, $Res Function(_$_Data) then) =
      __$$_DataCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? mobileNumber,
      String? countryCode,
      bool? isTopUpDone,
      DeviceAuthStatus deviceAuthStatus,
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
      UserType userType,
      bool isMobileNumberVerified,
      bool isEmailVerified,
      bool isNotificationSet,
      bool isCardPersonalised,
      bool isPersonalisationDone,
      bool isObDataSynced,
      bool isObDataAuthorisationSuccess,
      @JsonKey(name: 'IsTopUpSkipped') bool? isTopUpSkipped});

  @override
  $NotificationsCopyWith<$Res>? get notifications;
}

/// @nodoc
class __$$_DataCopyWithImpl<$Res> extends _$DataCopyWithImpl<$Res, _$_Data>
    implements _$$_DataCopyWith<$Res> {
  __$$_DataCopyWithImpl(_$_Data _value, $Res Function(_$_Data) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobileNumber = freezed,
    Object? countryCode = freezed,
    Object? isTopUpDone = freezed,
    Object? deviceAuthStatus = null,
    Object? isPasswordEnabled = freezed,
    Object? isBankLinked = freezed,
    Object? isKycDone = freezed,
    Object? isKybDone = freezed,
    Object? weavrClientId = freezed,
    Object? isWalletCreated = freezed,
    Object? isSetupComplete = freezed,
    Object? isPaymentAccountEnabled = freezed,
    Object? isPaymentAccountCreated = freezed,
    Object? isPaymentCardCreated = freezed,
    Object? notifications = freezed,
    Object? email = freezed,
    Object? userType = null,
    Object? isMobileNumberVerified = null,
    Object? isEmailVerified = null,
    Object? isNotificationSet = null,
    Object? isCardPersonalised = null,
    Object? isPersonalisationDone = null,
    Object? isObDataSynced = null,
    Object? isObDataAuthorisationSuccess = null,
    Object? isTopUpSkipped = freezed,
  }) {
    return _then(_$_Data(
      mobileNumber: freezed == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      isTopUpDone: freezed == isTopUpDone
          ? _value.isTopUpDone
          : isTopUpDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      deviceAuthStatus: null == deviceAuthStatus
          ? _value.deviceAuthStatus
          : deviceAuthStatus // ignore: cast_nullable_to_non_nullable
              as DeviceAuthStatus,
      isPasswordEnabled: freezed == isPasswordEnabled
          ? _value.isPasswordEnabled
          : isPasswordEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isBankLinked: freezed == isBankLinked
          ? _value.isBankLinked
          : isBankLinked // ignore: cast_nullable_to_non_nullable
              as bool?,
      isKycDone: freezed == isKycDone
          ? _value.isKycDone
          : isKycDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      isKybDone: freezed == isKybDone
          ? _value.isKybDone
          : isKybDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      weavrClientId: freezed == weavrClientId
          ? _value.weavrClientId
          : weavrClientId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isWalletCreated: freezed == isWalletCreated
          ? _value.isWalletCreated
          : isWalletCreated // ignore: cast_nullable_to_non_nullable
              as bool?,
      isSetupComplete: freezed == isSetupComplete
          ? _value.isSetupComplete
          : isSetupComplete // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPaymentAccountEnabled: freezed == isPaymentAccountEnabled
          ? _value.isPaymentAccountEnabled
          : isPaymentAccountEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPaymentAccountCreated: freezed == isPaymentAccountCreated
          ? _value.isPaymentAccountCreated
          : isPaymentAccountCreated // ignore: cast_nullable_to_non_nullable
              as bool?,
      isPaymentCardCreated: freezed == isPaymentCardCreated
          ? _value.isPaymentCardCreated
          : isPaymentCardCreated // ignore: cast_nullable_to_non_nullable
              as bool?,
      notifications: freezed == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as Notifications?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      isMobileNumberVerified: null == isMobileNumberVerified
          ? _value.isMobileNumberVerified
          : isMobileNumberVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isEmailVerified: null == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      isNotificationSet: null == isNotificationSet
          ? _value.isNotificationSet
          : isNotificationSet // ignore: cast_nullable_to_non_nullable
              as bool,
      isCardPersonalised: null == isCardPersonalised
          ? _value.isCardPersonalised
          : isCardPersonalised // ignore: cast_nullable_to_non_nullable
              as bool,
      isPersonalisationDone: null == isPersonalisationDone
          ? _value.isPersonalisationDone
          : isPersonalisationDone // ignore: cast_nullable_to_non_nullable
              as bool,
      isObDataSynced: null == isObDataSynced
          ? _value.isObDataSynced
          : isObDataSynced // ignore: cast_nullable_to_non_nullable
              as bool,
      isObDataAuthorisationSuccess: null == isObDataAuthorisationSuccess
          ? _value.isObDataAuthorisationSuccess
          : isObDataAuthorisationSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isTopUpSkipped: freezed == isTopUpSkipped
          ? _value.isTopUpSkipped
          : isTopUpSkipped // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_Data implements _Data {
  _$_Data(
      {this.mobileNumber,
      this.countryCode,
      this.isTopUpDone,
      this.deviceAuthStatus = DeviceAuthStatus.notSet,
      this.isPasswordEnabled,
      this.isBankLinked,
      this.isKycDone,
      this.isKybDone,
      this.weavrClientId,
      this.isWalletCreated,
      this.isSetupComplete,
      this.isPaymentAccountEnabled,
      this.isPaymentAccountCreated,
      this.isPaymentCardCreated,
      this.notifications,
      this.email,
      this.userType = UserType.root,
      this.isMobileNumberVerified = false,
      this.isEmailVerified = false,
      this.isNotificationSet = false,
      this.isCardPersonalised = false,
      this.isPersonalisationDone = false,
      this.isObDataSynced = false,
      this.isObDataAuthorisationSuccess = false,
      @JsonKey(name: 'IsTopUpSkipped') this.isTopUpSkipped});

  factory _$_Data.fromJson(Map<String, dynamic> json) => _$$_DataFromJson(json);

  @override
  final String? mobileNumber;
  @override
  final String? countryCode;
  @override
  final bool? isTopUpDone;
  @override
  @JsonKey()
  final DeviceAuthStatus deviceAuthStatus;
  @override
  final bool? isPasswordEnabled;
  @override
  final bool? isBankLinked;
  @override
  final bool? isKycDone;
  @override
  final bool? isKybDone;
  @override
  final dynamic weavrClientId;
  @override
  final bool? isWalletCreated;
  @override
  final bool? isSetupComplete;
  @override
  final bool? isPaymentAccountEnabled;
  @override
  final bool? isPaymentAccountCreated;
  @override
  final bool? isPaymentCardCreated;
  @override
  final Notifications? notifications;
  @override
  final String? email;
  @override
  @JsonKey()
  final UserType userType;
  @override
  @JsonKey()
  final bool isMobileNumberVerified;
  @override
  @JsonKey()
  final bool isEmailVerified;
  @override
  @JsonKey()
  final bool isNotificationSet;
  @override
  @JsonKey()
  final bool isCardPersonalised;
  @override
  @JsonKey()
  final bool isPersonalisationDone;
  @override
  @JsonKey()
  final bool isObDataSynced;
  @override
  @JsonKey()
  final bool isObDataAuthorisationSuccess;
  @override
  @JsonKey(name: 'IsTopUpSkipped')
  final bool? isTopUpSkipped;

  @override
  String toString() {
    return 'Data(mobileNumber: $mobileNumber, countryCode: $countryCode, isTopUpDone: $isTopUpDone, deviceAuthStatus: $deviceAuthStatus, isPasswordEnabled: $isPasswordEnabled, isBankLinked: $isBankLinked, isKycDone: $isKycDone, isKybDone: $isKybDone, weavrClientId: $weavrClientId, isWalletCreated: $isWalletCreated, isSetupComplete: $isSetupComplete, isPaymentAccountEnabled: $isPaymentAccountEnabled, isPaymentAccountCreated: $isPaymentAccountCreated, isPaymentCardCreated: $isPaymentCardCreated, notifications: $notifications, email: $email, userType: $userType, isMobileNumberVerified: $isMobileNumberVerified, isEmailVerified: $isEmailVerified, isNotificationSet: $isNotificationSet, isCardPersonalised: $isCardPersonalised, isPersonalisationDone: $isPersonalisationDone, isObDataSynced: $isObDataSynced, isObDataAuthorisationSuccess: $isObDataAuthorisationSuccess, isTopUpSkipped: $isTopUpSkipped)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Data &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.isTopUpDone, isTopUpDone) ||
                other.isTopUpDone == isTopUpDone) &&
            (identical(other.deviceAuthStatus, deviceAuthStatus) ||
                other.deviceAuthStatus == deviceAuthStatus) &&
            (identical(other.isPasswordEnabled, isPasswordEnabled) ||
                other.isPasswordEnabled == isPasswordEnabled) &&
            (identical(other.isBankLinked, isBankLinked) ||
                other.isBankLinked == isBankLinked) &&
            (identical(other.isKycDone, isKycDone) ||
                other.isKycDone == isKycDone) &&
            (identical(other.isKybDone, isKybDone) ||
                other.isKybDone == isKybDone) &&
            const DeepCollectionEquality()
                .equals(other.weavrClientId, weavrClientId) &&
            (identical(other.isWalletCreated, isWalletCreated) ||
                other.isWalletCreated == isWalletCreated) &&
            (identical(other.isSetupComplete, isSetupComplete) ||
                other.isSetupComplete == isSetupComplete) &&
            (identical(
                    other.isPaymentAccountEnabled, isPaymentAccountEnabled) ||
                other.isPaymentAccountEnabled == isPaymentAccountEnabled) &&
            (identical(
                    other.isPaymentAccountCreated, isPaymentAccountCreated) ||
                other.isPaymentAccountCreated == isPaymentAccountCreated) &&
            (identical(other.isPaymentCardCreated, isPaymentCardCreated) ||
                other.isPaymentCardCreated == isPaymentCardCreated) &&
            (identical(other.notifications, notifications) ||
                other.notifications == notifications) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.isMobileNumberVerified, isMobileNumberVerified) ||
                other.isMobileNumberVerified == isMobileNumberVerified) &&
            (identical(other.isEmailVerified, isEmailVerified) ||
                other.isEmailVerified == isEmailVerified) &&
            (identical(other.isNotificationSet, isNotificationSet) ||
                other.isNotificationSet == isNotificationSet) &&
            (identical(other.isCardPersonalised, isCardPersonalised) ||
                other.isCardPersonalised == isCardPersonalised) &&
            (identical(other.isPersonalisationDone, isPersonalisationDone) ||
                other.isPersonalisationDone == isPersonalisationDone) &&
            (identical(other.isObDataSynced, isObDataSynced) ||
                other.isObDataSynced == isObDataSynced) &&
            (identical(other.isObDataAuthorisationSuccess,
                    isObDataAuthorisationSuccess) ||
                other.isObDataAuthorisationSuccess ==
                    isObDataAuthorisationSuccess) &&
            (identical(other.isTopUpSkipped, isTopUpSkipped) ||
                other.isTopUpSkipped == isTopUpSkipped));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        mobileNumber,
        countryCode,
        isTopUpDone,
        deviceAuthStatus,
        isPasswordEnabled,
        isBankLinked,
        isKycDone,
        isKybDone,
        const DeepCollectionEquality().hash(weavrClientId),
        isWalletCreated,
        isSetupComplete,
        isPaymentAccountEnabled,
        isPaymentAccountCreated,
        isPaymentCardCreated,
        notifications,
        email,
        userType,
        isMobileNumberVerified,
        isEmailVerified,
        isNotificationSet,
        isCardPersonalised,
        isPersonalisationDone,
        isObDataSynced,
        isObDataAuthorisationSuccess,
        isTopUpSkipped
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_DataCopyWith<_$_Data> get copyWith =>
      __$$_DataCopyWithImpl<_$_Data>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_DataToJson(
      this,
    );
  }
}

abstract class _Data implements Data {
  factory _Data(
      {final String? mobileNumber,
      final String? countryCode,
      final bool? isTopUpDone,
      final DeviceAuthStatus deviceAuthStatus,
      final bool? isPasswordEnabled,
      final bool? isBankLinked,
      final bool? isKycDone,
      final bool? isKybDone,
      final dynamic weavrClientId,
      final bool? isWalletCreated,
      final bool? isSetupComplete,
      final bool? isPaymentAccountEnabled,
      final bool? isPaymentAccountCreated,
      final bool? isPaymentCardCreated,
      final Notifications? notifications,
      final String? email,
      final UserType userType,
      final bool isMobileNumberVerified,
      final bool isEmailVerified,
      final bool isNotificationSet,
      final bool isCardPersonalised,
      final bool isPersonalisationDone,
      final bool isObDataSynced,
      final bool isObDataAuthorisationSuccess,
      @JsonKey(name: 'IsTopUpSkipped') final bool? isTopUpSkipped}) = _$_Data;

  factory _Data.fromJson(Map<String, dynamic> json) = _$_Data.fromJson;

  @override
  String? get mobileNumber;
  @override
  String? get countryCode;
  @override
  bool? get isTopUpDone;
  @override
  DeviceAuthStatus get deviceAuthStatus;
  @override
  bool? get isPasswordEnabled;
  @override
  bool? get isBankLinked;
  @override
  bool? get isKycDone;
  @override
  bool? get isKybDone;
  @override
  dynamic get weavrClientId;
  @override
  bool? get isWalletCreated;
  @override
  bool? get isSetupComplete;
  @override
  bool? get isPaymentAccountEnabled;
  @override
  bool? get isPaymentAccountCreated;
  @override
  bool? get isPaymentCardCreated;
  @override
  Notifications? get notifications;
  @override
  String? get email;
  @override
  UserType get userType;
  @override
  bool get isMobileNumberVerified;
  @override
  bool get isEmailVerified;
  @override
  bool get isNotificationSet;
  @override
  bool get isCardPersonalised;
  @override
  bool get isPersonalisationDone;
  @override
  bool get isObDataSynced;
  @override
  bool get isObDataAuthorisationSuccess;
  @override
  @JsonKey(name: 'IsTopUpSkipped')
  bool? get isTopUpSkipped;
  @override
  @JsonKey(ignore: true)
  _$$_DataCopyWith<_$_Data> get copyWith => throw _privateConstructorUsedError;
}
