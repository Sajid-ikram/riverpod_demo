
import 'package:flutter/services.dart';

class UserAgentRepository {
  static Future<String> details() async {
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      return "FkUserAgent.properties.toString()";
    } on PlatformException {
      return '{}';
    }
  }
}
