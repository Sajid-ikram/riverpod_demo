import 'dart:io';
import 'dart:math';
import 'package:finz/share/app_exceptions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'constants.dart';
import 'global.dart';

class AppUtils {
  //Get device type
  static String getDeviceType() {
    if (Platform.isAndroid) {
      return "android";
    } else if (Platform.isIOS) {
      return "ios";
    } else {
      return "unknown";
    }
  }


  //Get random imageUrl
  static String getRandomImageUrl() {
    var nextInt = Random().nextInt(100);
    return "https://picsum.photos/id/$nextInt/600/600";
  }

  //Get random boolen
  static bool getRandomBoolen() {
    return Random().nextBool();
  }

  ///date format in dd/mm/yyyy
  static String getDateFormat(DateTime? date) {
    if (date == null) {
      return "";
    }
    return "${date.day}/${date.month}/${date.year}";
  }

  static EdgeInsets getScreenPadding({
    double left = ScreenPadding.left,
    double top = ScreenPadding.top,
    double right = ScreenPadding.right,
    double bottom = ScreenPadding.bottom,
  }) {
    return EdgeInsets.fromLTRB(left, top, right, bottom);
  }

  static EdgeInsets getHorizontalScreenPadding() {
    return const EdgeInsets.symmetric(
      horizontal: ScreenPadding.horizontal,
    );
  }

  static EdgeInsets getBnbPaddingOfButton({
    double bottom = ButtonPadding.bottom,
    double top = ButtonPadding.top,
    double left = ButtonPadding.left,
    double right = ButtonPadding.right,
  }) {
    return EdgeInsets.fromLTRB(left, top, right, bottom);
  }

  static void handleError(
    Object? next,
    BuildContext context, {
    Function()? onRetry,
    //some random status code
    int ignoreStatusCode = 1000,
  }) {
    print("Error: $next");
    if (next is AsyncError && next.isLoading == false) {
      if (next.error is SessionExpireExpection) {
        print("Session expired+++++++++++++++++++++++++++++ 1");
      /*  final box = await Hive.openBox('authBox');
        await box.clear();
        AppRoutes(context).push(LoginSignupScreen());*/
      } else if (next.error is AppException) {
        AppException expection = next.error as AppException;
        if (expection.statusCode != ignoreStatusCode) {
          toast(expection.message);
        }
      } /*else if (next.error is StepUpRequiredException) {
        StepupService().handleStepUp(
          context,
          onComplete: () {
            Navigator.pop(context);
          },
          forceStepUp: true,
        );
      }*/ else if (next.error is HideErrorMessagesException) {
        //do nothing
      } else {
        toast(AppConstants.generalError);
      }
    }
  }

  static String getErrorMessage(Object e) {
    if (e is AppException) {
      return e.message;
    } else {
      return AppConstants.generalError;
    }
  }

  /*static void showSuccessMesssage({required String message}) {
    toast(message);
  }*/

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getBottomPadding(BuildContext context) {
    return MediaQuery.of(context).viewPadding.bottom;
  }

  static double getTopPadding(BuildContext context) {
    return MediaQuery.of(context).viewPadding.top;
  }

  static String randomKey() {
    return Random().nextInt(1000000).toString();
  }

  static bool isIos() {
    return Platform.isIOS;
  }

  static String getRandomId() {
    return Random().nextInt(1000000).toString();
  }

  static double getSlidePanelMinHeight(BuildContext context) {
    // return AppUtils.getScreenHeight(context) / 6.8 + getBottomPadding(context);

    return AppUtils.getScreenHeight(context) / 9 +
        getBottomPadding(context) +
        30;
  }

  static Map<String, dynamic> removeNullFromMap(Map<String, dynamic> map) {
    map.removeWhere((key, value) => value == null);
    return map;
  }

/*  static showOrHideRestrictedAlert(WidgetRef ref, {bool showAlert = true}) {
    ref.read(showRestrictedAlert.notifier).state = showAlert;
  }*/

  // static double appbarHeight(BuildContext context) {
  //   double appBarHeight =
  //       GlobalProvider().appBarHeight + MediaQuery.of(context).padding.top;
  //   return appBarHeight;
  // }

  static void setupScrollListener(
      {required ScrollController scrollController,
      Function? onAtTop,
      Function? onAtBottom}) {
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        // Reach the top of the list
        if (scrollController.position.pixels == 0) {
          onAtTop?.call();
        }
        // Reach the bottom of the list
        else {
          onAtBottom?.call();
        }
      }
    });
  }

  static double getViewPortFractionVertical(BuildContext context) {
    double viewportFraction = 0.87;
    if (AppUtils.getScreenHeight(context) > 800) {
      viewportFraction = 0.7;
    }
    if (AppUtils.getScreenHeight(context) > 1000) {
      viewportFraction = 0.6;
    }
    if (AppUtils.getScreenHeight(context) > 1200) {
      viewportFraction = 0.5;
    }
    if (AppUtils.getScreenHeight(context) > 1400) {
      viewportFraction = 0.4;
    }
    if (AppUtils.getScreenHeight(context) > 1600) {
      viewportFraction = 0.3;
    }
    if (AppUtils.getScreenHeight(context) > 1800) {
      viewportFraction = 0.2;
    }
    if (AppUtils.getScreenHeight(context) > 2000) {
      viewportFraction = 0.1;
    }
    return viewportFraction;
  }

/*  static CarouselOptions carouselOption(BuildContext context,
      {dynamic Function(int, CarouselPageChangedReason)? onPageChanged}) {
    return CarouselOptions(
        height: _getCarsoulBodyHeight(context),
        viewportFraction: 1,
        // padEnds: false,
        enlargeCenterPage: true,
        enableInfiniteScroll: false,
        reverse: false,
        scrollDirection: Axis.horizontal,
        onPageChanged: onPageChanged);
  }*/

/*  static FormatBalance formatBalance(double? value) {
    if (value == null) {
      return FormatBalance(
        sign: '',
        pounds: 0,
        penceString: '00',
      );
    }
    String sign = '';
    if (value < 0) {
      sign = '-';
      value = -value;
    }
    value = value / 100;
    int pounds = value.floor();
    int pence = ((value - pounds) * 100).round();
    String penceString = pence.toString().padLeft(2, '0');

    FormatBalance balance = FormatBalance(
      sign: sign,
      pounds: pounds,
      penceString: penceString,
    );
    return balance;
  }*/

  // static Future<Object?> navigateToCreatePinRootUser(BuildContext context) {
  //   return Navigator.pushNamed(
  //     context,
  //     CustomOnboardingScreen.routeName,
  //     arguments: OnboardingModal(
  //       widget: const CreatePinCode(),
  //       submitFunction: () {},
  //       showBottomButton: false,
  //     ),
  //   );
  // }

/*  static void listenError({
    required BuildContext context,
    required notifier,
    required WidgetRef ref,
  }) {
    ref.listen(notifier, (previous, next) {
      if (next is AsyncError) {
        AppUtils.handleError(next, context);
      }
    });
  }*/

  static double _getCarsoulBodyHeight(BuildContext context) {
    double topPadding =
        MediaQuery.of(context).padding.top + AppConstants.appBarHeight + 10;
    double bottomPadding = AppUtils.getSlidePanelMinHeight(context);
    double bodyHeight =
        MediaQuery.of(context).size.height - topPadding - bottomPadding - 50;
    return bodyHeight;
  }

  static String separatePascalCaseAndOutputInLowerCase(String input) {
    if (input.isEmpty) return input;

    String separated = input[0].toUpperCase();

    for (int i = 1; i < input.length; i++) {
      if (input[i].toUpperCase() == input[i]) {
        separated += ' ${input[i].toLowerCase()}';
      } else {
        separated += input[i];
      }
    }

    return separated.toLowerCase();
  }
}
