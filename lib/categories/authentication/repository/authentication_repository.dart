import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../Share/constants.dart';
import '../../../share/local_storage.dart';
import '../../../share/service/http_service.dart';
import '../../../share/urls.dart';

final authenticationRepositoryProvider = Provider.autoDispose((
  ProviderRef<AuthenticationRepository> ref,
) {
  return AuthenticationRepository();
});

class AuthenticationRepository {
  final HttpService httpService = HttpService();

  Future<void> verifyMobile({required Map<String, dynamic> body}) async {
    await httpService.postRequest(
      uri: AppUrls.verifyMobile,
      json: body,
    );
  }

  //post resent otp
/*  Future<void> resendOtp({required String mobile}) async {
    await httpService.postRequest(
      uri: AppUrls.resendOTPMobile,
      json: {'mobileNumber': mobile, 'countryCode': AppConstants.countryCode},
    );
  }*/

  Future<void> verifyEmail({required String otp}) async {
    await httpService.postRequest(
      uri: AppUrls.verifyEmail,
      json: {'otp': otp, 'email': LocalStorage.getEmail()},
    );
  }

/*  Future<void> verifyPhone({required String otp}) async {
    await httpService.putRequest(
      url: "https://api.finzcard.com/dev/auth/verify-mobile",
      json: {'otp': otp, 'email': LocalStorage.getPhone()},
    );
  }*/

  /* String title({required OtpMobileUse use}) {
    switch (use) {
      case OtpMobileUse.signup:
        return 'Mobile verification';

      case OtpMobileUse.stepup:
        return 'Enable two-factor authentication (2FA)';
    }
  }
*/
 Future<String>  resendCodeMobileSignup() async {
   print(LocalStorage.getPhone());
   print(LocalStorage.getUID());
   print("---------------------------------------------");
    var response =  await HttpService().postRequest(
      uri: AppUrls.sendMobileOtp ,
      json: {
        "phone": AppConstants.countryCode + LocalStorage.getPhone(),
        "uid": LocalStorage.getUID(),
      },
    );
    return response;
  }

  Future<String> resendCodeEmailVerify(String email) async {
    String response =  await HttpService().postRequest(
      uri: AppUrls.sendEmailOtp,
      json: {"email": email},
    );
    return response;
  }

}
