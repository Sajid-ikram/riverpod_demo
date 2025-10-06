import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../app_config.dart';

class Global {
  static Environment environment = Environment.prod;
  static bool corporate = false;
  static String idempoToken = '';
  static int inactivityTimeoutDurationInSeconds = 290;

  static updateIdempoToken({String? token}) {
    idempoToken = token ?? DateTime.now().millisecondsSinceEpoch.toString();
    log('idempo token updated: $idempoToken');
  }
}

toast(msg) {
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: const Color(0xff303030),
      textColor: Colors.white,
      fontSize: 16.0);
}
