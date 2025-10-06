import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Share/enums.dart';
import '../repository/authentication_repository.dart';

final resendCodeNotifier =
    StateNotifierProvider.autoDispose<ResendCodeNotifier, AsyncValue>((ref) {
      return ResendCodeNotifier(ref.watch(authenticationRepositoryProvider));
    });

class ResendCodeNotifier extends StateNotifier<AsyncValue> {
  final AuthenticationRepository _authenticationRepository;

  ResendCodeNotifier(this._authenticationRepository)
    : super(const AsyncData(''));

  ///No need to pass mobile number for email resend code
  Future<void> resendCode({
    required ResendOtpType resendOtpType,
    String email = '',
    bool silent = false,
  }) async {
    if (!silent) {
      state = const AsyncLoading();
    }

    try {
      String resendMessage = '';
      switch (resendOtpType) {
        case ResendOtpType.mobileStepup:
        // Handle mobile step-up case if needed
          break;
        case ResendOtpType.mobileSignup:
          resendMessage =
          await _authenticationRepository.resendCodeMobileSignup();
          break;
        case ResendOtpType.email:
          resendMessage =
          await _authenticationRepository.resendCodeEmailVerify(email);
          break;
      }

      final Map<String, dynamic> json = jsonDecode(resendMessage);
      final String message = json['message'] ?? '';

      if (!silent) {
        state = AsyncData(message);
      }
    } catch (e) {
      if (!silent) {
        state = AsyncError(e, StackTrace.current);
      }
    }
  }

}
