import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../Share/constants.dart';
import '../../../share/local_storage.dart';
import '../arguments/otp_mobile_arguments.dart';
import '../repository/authentication_repository.dart';

final mobileVerifyNotifier =
    StateNotifierProvider.autoDispose<MobileVerifyNotifier, AsyncValue>((ref) {
      return MobileVerifyNotifier(ref.watch(authenticationRepositoryProvider));
    });

class MobileVerifyNotifier extends StateNotifier<AsyncValue> {
  final AuthenticationRepository _otpRepository;

  MobileVerifyNotifier(this._otpRepository) : super(const AsyncData(''));

  Future<void> verifyMobile({
    required String otp,
    required OtpMobileArguments arguments,
  }) async {
    try {
      state = const AsyncLoading();
      await _otpRepository.verifyMobile(
        body: {"phone": AppConstants.countryCode + LocalStorage.getPhone(), "otp": otp},
      );


      state = const AsyncData('');
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}
