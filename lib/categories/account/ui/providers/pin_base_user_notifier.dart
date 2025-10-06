import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../account_repository.dart';
import '../pin/pin_base_user.dart';

final pinBaseUserNotifier =
    StateNotifierProvider.autoDispose<PinBaseUserNotifier, AsyncValue>((ref) {
  return PinBaseUserNotifier(ref.watch(accountRepositoryProvider));
});

class PinBaseUserNotifier extends StateNotifier<AsyncValue> {
  final AccountRepository _accountRepository;

  PinBaseUserNotifier(this._accountRepository) : super(const AsyncData(''));

  Future<void> continueWithPin({
    required String pin,
    required String phone,

  }) async {
    try {
      state = const AsyncLoading();
      await _accountRepository.authenticateWithPin(pin: pin, phone:  phone);

      state = const AsyncData('');
    } catch (e, s) {
      state = AsyncError(e, s);
    }
  }
}
