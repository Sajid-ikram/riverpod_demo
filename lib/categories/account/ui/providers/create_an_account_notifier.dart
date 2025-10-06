import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../Share/enums.dart';
import '../../../../share/app_exceptions.dart';
import '../../../../share/local_storage.dart';
import '../../../authentication/arguments/otp_mobile_arguments.dart';
import '../../../authentication/ui/otp_email.dart';
import '../../../authentication/ui/otp_mobile.dart';
import '../../account_repository.dart';
import '../../models/user_meta_model/data.dart';
import '../../models/user_meta_model/user_meta_model.dart';
import '../details/personal_details.dart';

final createAnAccountNotifier = StateNotifierProvider.autoDispose<
    CreateAnAccountNotifier, AsyncValue<Widget>>((ref) {
  return CreateAnAccountNotifier(ref.watch(accountRepositoryProvider));
});

class CreateAnAccountNotifier extends StateNotifier<AsyncValue<Widget>> {
  final AccountRepository _accountRepository;

  CreateAnAccountNotifier(this._accountRepository)
      : super(const AsyncData(SizedBox()));

  Future<void> signup(
      {required String phoneNumber, required BuildContext context}) async {
    try {
      state = const AsyncLoading();
      phoneNumber = _accountRepository.validatePhoneNumber(phoneNumber);
      await LocalStorage.deleteAllHiveAndSecureStorage();
      StatefulWidget navWidget = await getNavigationWidgetAfterSignup(
        phoneNumber: phoneNumber,
      );
      await _saveLocally(phoneNumber);

      state = AsyncData(navWidget);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> _saveLocally(String phoneNumber) async {
    await LocalStorage.setPhone(phoneNumber);

    await LocalStorage.setIsAuthCompleted(false);
  }

  Future<StatefulWidget> getNavigationWidgetAfterSignup(
      {required String phoneNumber}) async {
    /*try {
      UserMetaModel meta =
          await _accountRepository.getUserMeta(phone: phoneNumber);
      if (meta.data?.isEmailVerified == false) {
        return const OtpEmail(
          use: OtpEmailUse.authorizedUser,
        );

      } else {
        throw AppException(
            message: 'Looks like you already have an account. Please login');
      }
    } catch (e) {
      if (e is AppException && e.statusCode == 404) {
        return const PersonalDetails();
      }
      rethrow;
    }*/

    //return  OtpMobile(arguments: OtpMobileArguments(otpMobileUse: OtpMobileUse.signup),);
    //return  OtpEmail(use: OtpEmailUse.signup,);
    return const PersonalDetails();
  }
}




