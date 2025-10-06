// ignore_for_file: unused_import

import 'package:finz/share/theme.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as provider;

import 'Share/colors.dart';
import 'Share/global.dart';
import 'app_config.dart';
import 'categories/account/account_repository.dart';
import 'categories/chat/provider/file_picker_provider.dart';
import 'categories/chat/provider/message_provider.dart';

/*final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> initNotifications() async {
  const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  const DarwinInitializationSettings iOSInit = DarwinInitializationSettings();

  const InitializationSettings settings = InitializationSettings(
    android: androidInit,
    iOS: iOSInit,
  );

  await flutterLocalNotificationsPlugin.initialize(settings);
}*/

class FinzApp extends StatelessWidget {
  const FinzApp({
    Key? key,
  }) : super(key: key);

  void initState() {
    //initNotifications();
  }

  @override
  Widget build(BuildContext context) {
    Global.environment = AppConfig.of(context).environment;
    Global.corporate = AppConfig.of(context).isCorporate;

    return  ProviderScope( // ✅ Wrap your app in ProviderScope
      child: MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({
    Key? key,
  }) : super(key: key);



  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:AppColors.scaffoldBackground,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.black,


    ));
/*    FirebaseAnalytics analytics = FirebaseAnalytics.instance;
    FirebaseAnalyticsObserver observer =
    FirebaseAnalyticsObserver(analytics: analytics);*/

    return provider.MultiProvider(
      providers: [
        provider.ChangeNotifierProvider(create: (_) => FilePickerProvider()),
        provider.ChangeNotifierProvider(create: (_) => MessageProvider()),

      ],
      child: MaterialApp(
        //navigatorObservers: <NavigatorObserver>[observer],
        debugShowCheckedModeBanner: false,

        home: AccountRepository().getInitialWrapper(
          isCorporate: AppConfig.of(context).isCorporate,
        ),
        themeMode: ThemeMode.dark,
        theme: themeData,
      ),
    );
  }
}
