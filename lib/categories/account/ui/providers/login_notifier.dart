import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../share/app_exceptions.dart';
import '../../../../share/local_storage.dart';
import '../../../chat/ai_cfo.dart';
import '../../../chat/chat.dart';
import '../../account_repository.dart';
import '../../models/user_meta_model/data.dart';
import '../../models/user_meta_model/user_meta_model.dart';
import '../login_signup/login_form.dart';
import '../pin/pin_base_user.dart';

final loginNotifier =
    StateNotifierProvider.autoDispose<LoginNotifier, AsyncValue<Widget>>((ref) {
  return LoginNotifier(ref.watch(accountRepositoryProvider));
});

class LoginNotifier extends StateNotifier<AsyncValue<Widget>> {
  final AccountRepository _accountRepository;

  LoginNotifier(this._accountRepository) : super(const AsyncData(SizedBox()));

  Future<void> login(
      {required String phoneNumber, required BuildContext context}) async {
    try {
      state = const AsyncLoading();

      await LocalStorage.deleteAllHiveAndSecureStorage();
      phoneNumber = _accountRepository.validatePhoneNumber(phoneNumber);

      StatefulWidget navWidget = PinBaseUser(
        args: PinBaseUserArguments(
          isToActiveteSession: false,
          isCreatePin: false,
        ),
      );
      _saveLocally(phoneNumber);
      state = AsyncData(navWidget);

    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  void _saveLocally(String phoneNumber) {
    LocalStorage.setPhone(phoneNumber);

    LocalStorage.setIsAuthCompleted(true);
  }

/*  Future<StatefulWidget> getNavigationWidgetAfterLogin(
      {required String phoneNumber}) async {
    try {
      print("---------------------------- 2 2 2 ----------------------------");
      UserMetaModel meta =
          await _accountRepository.getUserMeta(phone: phoneNumber);
      Data? metaData = meta.data;
      print("---------------------------- meta ----------------------------");
      print(meta);
      if (metaData?.userType == UserType.authorised &&
          metaData?.isEmailVerified == false) {
        throw AppException(message: 'User is not registered');
      } else if (metaData?.isPasswordEnabled == false) {
        if (metaData?.userType == UserType.base) {
          return PinBaseUser(
              args: PinBaseUserArguments(
            isToActiveteSession: false,
            isCreatePin: true,
          ));
        } else {
          return TempWidget();
          *//*return PinUiComponent(
            passcodeArguments: PasscodeArguments(
              passcodeUse: PasscodeUse.createPinRootUser,
            ),
          );*//*
        }
      } else if (metaData?.userType == UserType.base) {
        return PinBaseUser(
            args: PinBaseUserArguments(
                isToActiveteSession: false, isCreatePin: false));
      } else {
        return TempWidget();
        *//*return PinUiComponent(
          passcodeArguments: PasscodeArguments(
            passcodeUse: PasscodeUse.login,
          ),
        );*//*
      }
    } catch (e) {
      if (e is AppException && e.statusCode == 404) {
        throw AppException(message: 'User is not registered');
      }
      rethrow;
    }
  }*/
}

class TempWidget extends StatefulWidget {
  const TempWidget({super.key});

  @override
  State<TempWidget> createState() => _TempWidgetState();
}

class _TempWidgetState extends State<TempWidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Temp widget"),
    );
  }
}

