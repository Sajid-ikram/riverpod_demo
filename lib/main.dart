import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import '../app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'Share/constants.dart';
import 'finz_app.dart';


class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) {
        final isValidHost = host == "api.finzmoney.com";
        return isValidHost;
      };
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();

  HttpOverrides.global = MyHttpOverrides();


  await Hive.initFlutter();
  await Hive.openBox(HiveConstants.hiveBox);
  await Hive.openBox('authBox');

  // WeavrComponents().uxComponentsInitialise(
  //   ENV.sandbox,
  //   WeavrConfig.apiKeySandbox,
  // );

  if (kDebugMode) {
    // await LocalStorage.setPrimaryCardId('');
    // await LocalStorage.deleteAllHiveAndSecureStorage();
  }

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);

  //keep layout locked at portrait mode
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  // CrashlyticsService.handleCrahlitics();

  AppConfig configuredApp = const AppConfig(
    environment: Environment.dev,
    // 2
    appTitle: '[DEV] Finz',
    isCorporate: false,
    child: FinzApp(),
  );
// ignore: missing_provider_scope
  // runApp(configuredApp);
  runApp(configuredApp);
}
