// ignore_for_file: non_constant_identifier_names, constant_identifier_names


class AppAssets {
/*
  static const String shapeCompitiion = 'assets/images/shape_competition.png';
  static String cardNumberHtml = AppUrls.usedUrl == AppUrls.prodUrl
      ? "assets/html/card_details_production/cardnumber.html"
      : "assets/html/card_details/cardnumber.html";
  static String cvvHtml = AppUrls.usedUrl == AppUrls.prodUrl
      ? "assets/html/card_details_production/cvv.html"
      : "assets/html/card_details/cvv.html";

  static String pinHtml = AppUrls.usedUrl == AppUrls.prodUrl
      ? "assets/html/pin/pin_prod.html"
      : "assets/html/pin/pin_dev.html";

  static String kybHtml = AppUrls.usedUrl == AppUrls.prodUrl
      ? "assets/html/kyb/kyb_prod.html"
      : "assets/html/kyb/kyb_dev.html";
*/

  static String debitCard = 'assets/images/card/payment_card_text.png';

  static String challengeDetails = 'assets/images/challenge_details_icon.png';
  static String closeIcon = 'assets/images/icons/close_icon.png';
  static String greenTick = 'assets/images/icons/green_tick.png';
  static String currency = 'assets/images/transaction/currency.png';
  static String arrowLeft = 'assets/images/transaction/arrow_left.png';
  static String arrowRight = 'assets/images/transaction/arrow_right.png';
  static String trolley = 'assets/images/transaction/trolley.png';

  static String greenGradient = 'assets/images/green.png';
  static String greenGradient2 = 'assets/images/green2.png';
  static String lock = 'assets/images/lock.png';
  static String qr = 'assets/images/qr.png';

  static String starbucks = 'assets/images/recommended/starbucks.png';
  static String starbucks1 = 'assets/images/recommended/starbucks1.png';
  static String farfetch = 'assets/images/recommended/farfetch.png';
  static String farfetch1 = 'assets/images/recommended/farfetch1.png';

  static String cashbackCard = 'assets/images/card/cashback_card.png';
  static String paymentCard = 'assets/images/card/payment_card.png';
}

class BackgroundImages {
  static String challenge_card_1 =
      'assets/images/background/challenge_card_1.png';
  static String challenge_card_2 =
      'assets/images/background/challenge_card_2.png';
  static String challenge_detail_2 =
      'assets/images/background/challenge_detail_2.png';
  static String challenge_detail_3 =
      'assets/images/background/challenge_detail_3.png';
  static String challenge_detail_pop_up =
      'assets/images/background/challenge_detail_pop_up.png';
  static String hero_1 = 'assets/images/background/hero_1.png';
  static String hero_2 = 'assets/images/background/hero_2.png';
  static String hero_3 = 'assets/images/background/hero_3.png';
  static String recommended_1 = 'assets/images/background/recommended_1.png';
  static String recommended_2 = 'assets/images/background/recommended_2.png';
  static String recommended_3 = 'assets/images/background/recommended_3.png';
}

class AppConstants {
  static const String noInternet = 'No internet connection.';
  static const String connectionTimedOut =
      'Sorry, something went wrong. Please try again later.';
  static const String generalError =
      'Sorry, something went wrong. Please try again later.';
  static const String sessionExpireError =
      'Error! Session expired. Please login to continue.';
  // static EdgeInsets buttonPadding = EdgeInsets.fromLTRB(35.0, 10, 35.0, 40.0);
  static const String countryCode = '+1';
  static const String nameCannotContainNumbers =
      'Sorry, name cannot have numbers. Please check';

  static const String invalidNounce =
      'Sorry, unable to verify. Please check the 6-digit code you entered';

  static const String enterPin = 'Please enter the PIN';

  static const double navigationTabHeight = 37.0;
  static const double navigationTabPadding = 4;
  static const double bottomNavBarHeight =
      navigationTabHeight + navigationTabPadding * 2;

  static const double appBarHeight = 65.0;

  static String detaultImageUrl =
      'https://finzmoney.s3.eu-west-2.amazonaws.com/dev/challenge/IMG_c4_a0b4.png';

  static const int awaitingTimerInSec = 6;
  static const String currencySymbol = '\$';

  static const String sentryDevKey =
      'https://c22df4765eb7f0c8903c24110774b771@o4505781996945408.ingest.sentry.io/4505781999304704';
  static const String sentryStagingKey =
      'https://f0dd524f077735aa2a3b93c65479ef8d@o4505781996945408.ingest.sentry.io/4505782007627776';
  static const String sentryProdKey =
      'https://7680ed0f25280edd6c4bbc5461f93fae@o4505781996945408.ingest.sentry.io/4505782012411904';
  static const String sentryPartnerKey =
      'https://bfa3900171246b3245b50a55606e8631@o4505781996945408.ingest.sentry.io/4505782015295488';
}

class AppErrorMessages {
  static const String enterEmail = 'Please enter email id';
  static const String enterPhone = 'Please enter phone number';
  static const String cheeckPhoneNumber = 'Please check the phone number';
}

class ButtonPadding {
  static const double left = 25;
  static const double right = 25;
  static const double top = 0;
  static const double bottom = 35;
}

class ScreenPadding {
  static const double horizontal = 25;
  static const double left = horizontal;
  static const double right = horizontal;

  static const double top = 10;
  static const double bottom = 0;
}

class HiveConstants {
  static const String hiveBox = 'myBox';
  static const String phoneNoKey = 'phoneNoKey';
  static const String phoneNoSingupKey = 'phoneNoSingUpKey';
  static const String kycTokenKey = 'kycTokenKey';

  static const String primaryCardIdKey = 'primaryCardIdKey';

  static const String isTopupAlertClosedKey = 'isTopupAlertClosedKey';

  static const String isReturningUserKey = 'isReturningUserKey';

  static const String isSingupCompletedKey = 'isSingupCompletedKey';

  static const String isEmailVerifiedKey = 'isEmailVerifiedKey';

  static const String isMobileVerifiedKey = 'isMobileVerifiedKey';

  static const String secondaryCardIdKey = 'secondaryCardIdKey';

  static const String userType = 'userType';

  static const String isConfirmCardScreenShownKey =
      'isConfirmCardScreenShownKey';

  static const String chatSessionIdKey = 'chatSessionIdKey';
  static const String deviceAuthStatusKey = 'deviceAuthStatusKey';

  static const String emailKey = 'emailKey';
  static const String UIDKey = 'UIDKey';

  static const firstNameKey = 'firstNameKey';
}

class AnalyticsEvent {
  //when user tried to create pin for the first time
  static const String pin_creation = 'pin_creation';

  // When user enters phone number for signup
  static const String signup_phone_number_entered =
      'signup_phone_number_entered';

  // When user clicks on continue button in enter pin screen for login or after session expiry
  static String login_pin_entry_continue_clicked =
      'login_pin_entry_continue_clicked';

// When user clicks on the "Reset Pin" in the enter pin screen
  static String reset_pin_clicked = 'reset_pin_clicked';

  // When user clicks on the "Top up pending. Tap to email transfer"
  static String topup_pending_popup_clicked = 'topup_pending_popup_clicked';

//When the user click on the generate one time virtual card button
  static String generate_one_time_virtual_card_click =
      'generate_one_time_virtual_card_click';

  static String add_money_button_click = 'add_money_button_click';

//When user clicks on the eye icon in the card screen
  static String card_details_open = 'card_details_open';

// When the user clicks on the logout button on profile screen.
  static String logout_clicked_profile = 'logout_clicked_profile';

//When user confirm to logout after clicks on logout button in profile screen
  static String logout_confirmed = 'logout_confirmed';
}
