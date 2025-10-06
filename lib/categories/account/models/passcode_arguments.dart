
import '../../../Share/enums.dart';

class PasscodeArguments {
  final PasscodeUse passcodeUse;
  String? otp;

  ///Required for change pin
  final String? oldPin;
  PasscodeArguments({
    required this.passcodeUse,
    this.otp,
    this.oldPin,
  });
}
