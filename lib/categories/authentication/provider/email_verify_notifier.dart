import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Share/enums.dart';
import '../../../share/app_exceptions.dart';
import '../../chat/chat.dart';
import '../arguments/otp_mobile_arguments.dart';
import '../repository/authentication_repository.dart';
import '../ui/otp_mobile.dart';

final emailVerifyNotifier =
    StateNotifierProvider.autoDispose<EmailVerifyNotifier, AsyncValue>((ref) {
      return EmailVerifyNotifier(ref.watch(authenticationRepositoryProvider));
    });

class EmailVerifyNotifier extends StateNotifier<AsyncValue> {
  final AuthenticationRepository _otpRepository;

  EmailVerifyNotifier(this._otpRepository) : super(const AsyncData(''));

  ///No need to pass mobile number for email resend code
  Future<void> verifyEmail({required String otp}) async {
    try {
      state = const AsyncLoading();
      if (otp.length < 6) {
        throw AppException(message: 'Please enter a valid code');
      }

      await _otpRepository.verifyEmail(otp: otp);

     /* Widget navWidget = OtpMobile(
        arguments: OtpMobileArguments(otpMobileUse: OtpMobileUse.signup),
      );*/
      Widget navWidget = MyChat();

      state = AsyncData<Widget>(navWidget);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}


