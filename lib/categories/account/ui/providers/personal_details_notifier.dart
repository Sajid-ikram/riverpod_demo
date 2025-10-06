import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../Share/enums.dart';
import '../../../../share/local_storage.dart';
import '../../../authentication/arguments/otp_mobile_arguments.dart';
import '../../../authentication/ui/otp_email.dart';
import '../../../authentication/ui/otp_mobile.dart';
import '../../account_repository.dart';
import '../details/detail_complete.dart';

final personalDetailsNotifier = StateNotifierProvider.autoDispose<
  PersonalDetailsNotifier,
  AsyncValue<Widget>
>((ref) {
  return PersonalDetailsNotifier(ref.watch(accountRepositoryProvider));
});

class PersonalDetailsNotifier extends StateNotifier<AsyncValue<Widget>> {
  final AccountRepository _accountRepository;

  PersonalDetailsNotifier(this._accountRepository)
    : super(AsyncData(Container()));

  Future<void> continuePersonalDetails({
    required Map<String, dynamic> body,
  }) async {
    try {
      state = const AsyncLoading();

      await _accountRepository.signup(body: body);
      saveLocallyEmail(body['email'] ?? '');


      //Widget navWidget = OtpEmail(use: OtpEmailUse.signup);
      Widget navWidget = DetailCompletePage();

      state = AsyncData(navWidget);
    } catch (e, s) {
      state = AsyncError(e, s);
    }
  }

  void saveLocallyEmail(String email) {
    LocalStorage.setEmail(email);
    print("Email +++++++--------- : $email");
    print("Email saved locally ++++++++++ : ${LocalStorage.getEmail()}");
    LocalStorage.setIsMobileVerificationComplete(false);
    LocalStorage.setIsEmailVerificationComplete(false);
  }

}
