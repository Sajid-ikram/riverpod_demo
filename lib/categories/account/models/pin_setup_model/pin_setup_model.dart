import 'package:finz/Share/constants.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pin_setup_model.freezed.dart';
part 'pin_setup_model.g.dart';

@freezed
abstract class PinSetupModel with _$PinSetupModel {
  factory PinSetupModel({
    @Default(AppConstants.countryCode) String countryCode,
    String? mobileNumber,
    String? pin,
    String? deviceToken,
    String? deviceType,
  }) = _PinSetupModel;

  factory PinSetupModel.fromJson(Map<String, dynamic> json) =>
      _$PinSetupModelFromJson(json);
}
