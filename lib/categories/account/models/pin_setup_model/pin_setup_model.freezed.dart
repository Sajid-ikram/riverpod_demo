// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pin_setup_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

PinSetupModel _$PinSetupModelFromJson(Map<String, dynamic> json) {
  return _PinSetupModel.fromJson(json);
}

/// @nodoc
mixin _$PinSetupModel {
  String get countryCode => throw _privateConstructorUsedError;
  String? get mobileNumber => throw _privateConstructorUsedError;
  String? get pin => throw _privateConstructorUsedError;
  String? get deviceToken => throw _privateConstructorUsedError;
  String? get deviceType => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PinSetupModelCopyWith<PinSetupModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PinSetupModelCopyWith<$Res> {
  factory $PinSetupModelCopyWith(
          PinSetupModel value, $Res Function(PinSetupModel) then) =
      _$PinSetupModelCopyWithImpl<$Res, PinSetupModel>;
  @useResult
  $Res call(
      {String countryCode,
      String? mobileNumber,
      String? pin,
      String? deviceToken,
      String? deviceType});
}

/// @nodoc
class _$PinSetupModelCopyWithImpl<$Res, $Val extends PinSetupModel>
    implements $PinSetupModelCopyWith<$Res> {
  _$PinSetupModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countryCode = null,
    Object? mobileNumber = freezed,
    Object? pin = freezed,
    Object? deviceToken = freezed,
    Object? deviceType = freezed,
  }) {
    return _then(_value.copyWith(
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      mobileNumber: freezed == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      pin: freezed == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceToken: freezed == deviceToken
          ? _value.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_PinSetupModelCopyWith<$Res>
    implements $PinSetupModelCopyWith<$Res> {
  factory _$$_PinSetupModelCopyWith(
          _$_PinSetupModel value, $Res Function(_$_PinSetupModel) then) =
      __$$_PinSetupModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String countryCode,
      String? mobileNumber,
      String? pin,
      String? deviceToken,
      String? deviceType});
}

/// @nodoc
class __$$_PinSetupModelCopyWithImpl<$Res>
    extends _$PinSetupModelCopyWithImpl<$Res, _$_PinSetupModel>
    implements _$$_PinSetupModelCopyWith<$Res> {
  __$$_PinSetupModelCopyWithImpl(
      _$_PinSetupModel _value, $Res Function(_$_PinSetupModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? countryCode = null,
    Object? mobileNumber = freezed,
    Object? pin = freezed,
    Object? deviceToken = freezed,
    Object? deviceType = freezed,
  }) {
    return _then(_$_PinSetupModel(
      countryCode: null == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String,
      mobileNumber: freezed == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      pin: freezed == pin
          ? _value.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceToken: freezed == deviceToken
          ? _value.deviceToken
          : deviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_PinSetupModel implements _PinSetupModel {
  _$_PinSetupModel(
      {this.countryCode = AppConstants.countryCode,
      this.mobileNumber,
      this.pin,
      this.deviceToken,
      this.deviceType});

  factory _$_PinSetupModel.fromJson(Map<String, dynamic> json) =>
      _$$_PinSetupModelFromJson(json);

  @override
  @JsonKey()
  final String countryCode;
  @override
  final String? mobileNumber;
  @override
  final String? pin;
  @override
  final String? deviceToken;
  @override
  final String? deviceType;

  @override
  String toString() {
    return 'PinSetupModel(countryCode: $countryCode, mobileNumber: $mobileNumber, pin: $pin, deviceToken: $deviceToken, deviceType: $deviceType)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_PinSetupModel &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.pin, pin) || other.pin == pin) &&
            (identical(other.deviceToken, deviceToken) ||
                other.deviceToken == deviceToken) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, countryCode, mobileNumber, pin, deviceToken, deviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_PinSetupModelCopyWith<_$_PinSetupModel> get copyWith =>
      __$$_PinSetupModelCopyWithImpl<_$_PinSetupModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_PinSetupModelToJson(
      this,
    );
  }
}

abstract class _PinSetupModel implements PinSetupModel {
  factory _PinSetupModel(
      {final String countryCode,
      final String? mobileNumber,
      final String? pin,
      final String? deviceToken,
      final String? deviceType}) = _$_PinSetupModel;

  factory _PinSetupModel.fromJson(Map<String, dynamic> json) =
      _$_PinSetupModel.fromJson;

  @override
  String get countryCode;
  @override
  String? get mobileNumber;
  @override
  String? get pin;
  @override
  String? get deviceToken;
  @override
  String? get deviceType;
  @override
  @JsonKey(ignore: true)
  _$$_PinSetupModelCopyWith<_$_PinSetupModel> get copyWith =>
      throw _privateConstructorUsedError;
}
