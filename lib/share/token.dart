import 'dart:convert';
import 'dart:developer';

import 'package:finz/share/local_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'global.dart';

class Token {
  static const storage = FlutterSecureStorage();

  // static set(String token) async {
  //   await storage.write(key: 'tokenUser', value: token);
  //   log('token saved successfully: $token');
  //   LocalStorage.setIsAuthCompleted(true);
  //   Global.idempoToken = token;
  // }

  static Future<String> retrieve() async {
    String? authToken = await storage.read(key: 'x-auth-token');


    return authToken ?? "";
  }



  static Map<String, String> removeNull(Map<String, dynamic> json) {
    json.removeWhere((key, value) => value == null);
    return json.cast<String, String>();
  }

  static delete() async {
    await storage.delete(key: 'x-auth-token');
    await storage.delete(key: 'x-baas-token');
  }

  static setFromHeaders(Map<String, String> headers) async {
    String? authToken = headers['x-auth-token'];
    String? baasToken = headers['x-baas-token'];
    print('headers ------------- : $headers');
    print('authToken ------------- : $authToken');
    if (authToken != null) {
      await storage.write(key: 'x-auth-token', value: authToken);
      LocalStorage.setIsAuthCompleted(true);
      log('x-auth-token token saved successfully');
      Global.updateIdempoToken(token: authToken);
    }
    if (baasToken != null) {
      await storage.write(key: 'x-baas-token', value: baasToken);
      log('x-baas-token token saved successfully');
    }
    log(jsonEncode(headers));
  }
}
