

import '../../../Share/enums.dart';

class OtpMobileArguments {
  final OtpMobileUse otpMobileUse;
  final Function()? onComplete;

  OtpMobileArguments({
    required this.otpMobileUse,
    this.onComplete,
  });
}
