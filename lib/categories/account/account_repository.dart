import 'dart:convert';
import 'dart:developer';
import 'package:finz/Share/global.dart';
import 'package:finz/share/local_storage.dart';
import 'package:finz/share/service/http_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import '../../Share/enums.dart';
import '../../share/app_exceptions.dart';
import '../../share/urls.dart';
import '../authentication/arguments/otp_mobile_arguments.dart';
import '../authentication/ui/otp_email.dart';
import '../authentication/ui/otp_mobile.dart';
import '../chat/chat.dart';
import 'models/pin_setup_model/pin_setup_model.dart';
import 'models/signup_model.dart';
import 'models/user_meta_model/data.dart';
import 'models/user_meta_model/user_meta_model.dart';

import 'ui/login_signup/login_signup_screen.dart';
import 'ui/pin/pin_base_user.dart';

final accountRepositoryProvider = Provider((ref) {
  return AccountRepository();
});

class AccountRepository {
  HttpService httpService = HttpService();

/*
  Future<UserMetaModel> getUserMeta({String? phone}) async {
    final phoneNo = phone ?? LocalStorage.getPhone();
    String url = AppUrls.getUserMeta(mobileNumber: phoneNo);
    log('url: $url');
    final String response = await httpService.getRequest(url: url);

    UserMetaModel model = UserMetaModel.fromJson(jsonDecode(response));

    saveLocally(model);

    return model;
  }
*/

  Widget getInitialWrapper({bool isCorporate = false}) {
    // SessionCounterStream.stopRunning();
    if (false /*LocalStorage.getPhone().isNotEmpty &&
        LocalStorage.getIsAuthCompleted()*/ ) {
      UserType userType = LocalStorage.getUserType();
      switch (userType) {
        case UserType.authorised:
        case UserType.root:
        /*return PinUiComponent(
            passcodeArguments: PasscodeArguments(
              passcodeUse:
              // isCorporate ? PasscodeUse.loginBusiness :
              PasscodeUse.login,
            ),
          );*/

        case UserType.base:
          return PinBaseUser(
            args: PinBaseUserArguments(
              isToActiveteSession: false,
              isCreatePin: false,
            ),
          );
      }
    } else {
      final box = Hive.box('authBox');
      final token = box.get('idToken');
      bool isEmailVerified = LocalStorage.isEmailVerified();
      bool isMobileVerified = LocalStorage.isMobileVerified();

      print("-----------------+++++++++++++++++++1111");
      print(isMobileVerified);
      print(isEmailVerified);
      print("-----------------+++++++++++++++++++2222");
      // Delay is optional to simulate splash screen or loading
      if (token != null && token.toString().isNotEmpty) {
        //  return AI_CPO(token: "",);
        if (!isMobileVerified) {
          return OtpMobile(
            arguments: OtpMobileArguments(otpMobileUse: OtpMobileUse.signup),
          );
        } else if (!isEmailVerified) {
          return OtpEmail(use: OtpEmailUse.signup);
        } else {
          return MyChat();
        }
      } else {
        return LoginSignupScreen();
      }
      //return const LoginSignupScreen();
    }
  }

  void saveLocally(UserMetaModel model) {
    LocalStorage.setUserType(model.data?.userType);
    LocalStorage.setEmail(model.data?.email);
    LocalStorage.setPhone(model.data?.mobileNumber);
  }

  /*
  Future<void> createUserRequest({required Map<String, dynamic> body}) async {
    // Make HTTP POST request using http or dio
    await httpService.postRequest(
      uri: 'https://your-api.com/signup',
      json: body,
    );
  }*/

  Future<void> signup({required Map<String, dynamic> body}) async {
    await httpService
        .postRequest(
          uri: AppUrls.signUp,
          json: body,
        )
        .then((d) async {
          var response = json.decode(d);
          var signUpResponse = SignupResponseModel.fromJson(response);

          final idToken = signUpResponse.idToken;
          LocalStorage.setUID(signUpResponse.uid);

          final box = Hive.box('authBox');
          await box.put('idToken', idToken);
        });
  }

  Future<void> loginSignupWithPin({
    required PinSetupModel model,
    required String url,
  }) async {
    Map<String, dynamic> json = model.toJson();

    if (Global.corporate) {
      json = {...json, 'password': model.pin};
      json = json..remove('pin');
    }
    print("going through this ++++++++++++++++++++++++++++++");

    await httpService.postRequest(uri: url, json: json);
  }

  String validatePhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 11 && phoneNumber.startsWith('0')) {
      return phoneNumber.substring(1);
    } else if (phoneNumber.length == 10) {
      return phoneNumber;
    } else if (phoneNumber.isEmpty) {
      throw AppException(message: 'Please enter your phone number');
    } else {
      throw AppException(message: 'Please check the phone number');
    }
  }

  Future<void> authenticateWithPin({required String pin, required String phone}) async {
    Map<String, String> json;
    json =    {
      "password": pin,
      "phone": phone
    };


    var response =  await httpService.postRequest(uri: AppUrls.signIn, json: json);

    final data = jsonDecode(response);
    final idToken = data['id_token'];
    print('ID Token: $idToken');
    print(data);

    final box = Hive.box('authBox');
    await box.put('idToken', idToken);
    LocalStorage.setIsEmailVerificationComplete(true);
    LocalStorage.setIsMobileVerificationComplete(true);

    log('Token stored in Hive: $idToken');
  }

  String checkPhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 11 && phoneNumber.startsWith('0')) {
      return phoneNumber.substring(1);
      // toast("Please enter an valid number");
    } else {
      print('phone number: $phoneNumber');
      return phoneNumber;
    }
  }



  static UserType getUserTypeFromString(String userTypeString) {
    UserType userType = UserType.values.firstWhere(
      (element) => element.name == userTypeString,
      orElse: () => UserType.base,
    );
    return userType;
  }

  String? getPaymentId(Uri redirectUri) {
    String? paymentId;
    redirectUri.fragment.split('&').forEach((element) {
      if (element.contains('payment_id')) {
        paymentId = element.split('=')[1];
      }
    });
    return paymentId;
  }

  // Future<void> setupBusinessPassword(String pin, {required String url}) async {

  // }
}
