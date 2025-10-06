import 'dart:core';


import 'package:finz/Share/constants.dart';

import '../app_config.dart';
import 'global.dart';
import 'local_storage.dart';
//import 'package:http/http.dart' as http;

class AppUrls {
  static const devUrl = 'https://dev.finzcard.com';
  static const prodUrl = '';
  static const stageUrl = '';

  static String usedUrl = getUsedUrl();

  // static String userType =
  //     LocalStorage.isRootUser() ? 'user' : 'authorised-user';
  //  environment == Environment.prod ? prodUrl :  devUrl;

  /// --- ONBOARDING --- */

  //0.0 SignUp - Create an account
  static final signUp = '$usedUrl/auth/register';

  // static final setUserPin = '$usedUrl/user/setup/pin';
  static final signIn = '$usedUrl/auth/login';

  static final verifyMobile = '$usedUrl/auth/verify-mobile';
  static final verifyEmail = '$usedUrl/auth/verify-email';

  static final sendMobileOtp = '$usedUrl/auth/send-mobile-otp';
  static final sendEmailOtp = '$usedUrl/auth/send-email-otp';

  static final chatAsk = '$usedUrl/chat/ask';
  static final getPrompts = '$usedUrl/qbo/get-prompts';



  static String appConfig = '$usedUrl/app-config';

  static String getUsedUrl() {
    return devUrl;
  }
}

//
// "
// {
//   "
// }"status"": 200,"
// " ""message"": ""OK"",
// ""data"": [
//   { ""_id"": ""61eaeba9b342a0671d518bfc"",
//   ""userId"": ""61eaaf9eb342a0671d5189a5"",
//   ""cardDetailId"": { ""_id"": ""61eaeba8b342a0671d518bf6"", ""cardId"": ""107661603568222219"", ""referenceNumber"": ""69CZDFYHPCPZ"", ""referenceName"": ""payment-card"", ""brand"": ""MASTERCARD"", ""nameOnCard"": ""Mina Ross"", ""startMmyy"": ""0122"", ""endMmyy"": ""0125"", ""state"": { ""state"": ""ACTIVE"" }, ""type"": ""VIRTUAL"", ""category"": ""DEBIT_MODE"", ""tokenisedCcv"": ""xk39mKXc69MBfn2od2EACA=="", ""tokenisedCardNumber"": ""HkDZ5Sw2GTQBfn2od10ACA=="", ""createdAt"": ""2022-01-21T17:21:44.194Z"", ""updatedAt"": ""2022-01-21T17:21:44.194Z"", ""id"": 5, ""__v"": 0 }, ""status"": ""active"", ""parentBaasAccountId"": ""107661248773619725"", ""createdAt"": ""2022-01-21T17:21:45.105Z"", ""updatedAt"": ""2022-01-21T17:21:45.105Z"", ""id"": 4, ""__v"": 0 } ] }"
