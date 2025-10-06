import 'dart:developer';
import 'package:finz/Share/constants.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../categories/account/account_repository.dart';
import '../categories/account/models/user_meta_model/data.dart';

class LocalStorage {
  static final Box _box = Hive.box(HiveConstants.hiveBox);

//Get phone storage
  static String getPhone() {
    String number =  _box.get(HiveConstants.phoneNoKey, defaultValue: '');
    return number;
  }

  static Future<void> setPhone(String? phone) async {
    if (phone == null || phone.isEmpty) {
      return;
    }
    await _box.put(HiveConstants.phoneNoKey, phone);
  }

  //get email storage
  static String getEmail() {
    String email = _box.get(HiveConstants.emailKey, defaultValue: '');
    return email;
  }

  //set email storage
  static Future<void> setEmail(String? email) async {
    if (email == null || email.isEmpty) {
      return;
    }
    await _box.put(HiveConstants.emailKey, email);
  }

  //get email storage
  static String getUID() {
    String uid = _box.get(HiveConstants.UIDKey, defaultValue: '');
    return uid;
  }

  //set email storage
  static Future<void> setUID(String? uid) async {
    if (uid == null || uid.isEmpty) {
      return;
    }
    await _box.put(HiveConstants.UIDKey, uid);
  }

  //set user first name
  static Future<void> setFirstName(String? firstName) async {
    if (firstName == null || firstName.isEmpty) {
      return;
    }
    await _box.put(HiveConstants.firstNameKey, firstName);
  }

  //get user first name
  static String getFirstName() {
    String firstName = _box.get(HiveConstants.firstNameKey, defaultValue: '');
    return firstName;
  }

  static String getKycToken() {
    String token = _box.get(HiveConstants.kycTokenKey, defaultValue: '');
    return token;
  }

  static Future<void> setKycToken(String kycToken) async {
    await _box.put(HiveConstants.kycTokenKey, kycToken);
  }

  // Delete kyctoken storage
  static Future<void> deleteKycToken() async {
    await _box.delete(HiveConstants.kycTokenKey);
  }

  // Store cardid
  static Future<void> setPrimaryCardId(String cardId) async {
    if (cardId.isEmpty) return;
    await _box.put(HiveConstants.primaryCardIdKey, cardId);
  }

  //get card id
  static String getPrimaryCardId() {
    String cardId = _box.get(HiveConstants.primaryCardIdKey, defaultValue: '');
    return cardId;
  }

  //delete all from hive and flutterSecureStorage
  static Future<void> deleteAllHiveAndSecureStorage() async {
    final box = await Hive.openBox('authBox');
    await box.clear();
    await _box.clear();
    await const FlutterSecureStorage().deleteAll();
  }

  //set isReturning user
  static Future<void> setIsReturningUser(bool isReturningUser) async {
    await _box.put(HiveConstants.isReturningUserKey, isReturningUser);
  }

  //get isReturning user
  static bool getIsReturningUser() {
    bool isReturningUser =
        _box.get(HiveConstants.isReturningUserKey, defaultValue: false);
    return isReturningUser;
  }

  //set is singup completed
  static Future<void> setIsAuthCompleted(bool isSingupCompleted) async {
    await _box.put(HiveConstants.isSingupCompletedKey, isSingupCompleted);
  }

  static Future<void> setIsEmailVerificationComplete(bool value) async {
    await _box.put(HiveConstants.isEmailVerifiedKey, value);
  }

  static Future<void> setIsMobileVerificationComplete(bool value) async {
    print("++-*-*-*+-*-**-*-*-***-*-***-------------------------------");
    isMobileVerified();
    await _box.put(HiveConstants.isMobileVerifiedKey, value);
    isMobileVerified();
  }

  static bool isEmailVerified()  {
    var isEmailVerified = _box.get(HiveConstants.isEmailVerifiedKey);
    print('isEmailVerified: $isEmailVerified');
    if( isEmailVerified == null) {
      return false;
    }
    return isEmailVerified;
  }

  static bool isMobileVerified()  {
    //return _box.get(HiveConstants.isMobileVerifiedKey);
    var isMobileVerified = _box.get(HiveConstants.isMobileVerifiedKey);
    print('isMobileVerified: $isMobileVerified');
    if( isMobileVerified == null) {
      return false;
    }
    return isMobileVerified;

  }



  //get is singup completed
  static bool getIsAuthCompleted() {
    bool isSingupCompleted =
        _box.get(HiveConstants.isSingupCompletedKey, defaultValue: false);
    return isSingupCompleted;
  }

  /*static Future<void> clearAllRiverpod(WidgetRef ref) async {
    StepUpRepository().clear();
    ref.read(showRestrictedAlert.notifier).state = false;
    ref.read(tabIndexProvider.notifier).state = 2;
    ref.read(cardTypeProvider.notifier).state = CardType.primary;
    ref.read(setChatActive.notifier).state = false;
    ref.invalidate(getBalanceFutureProvider);

    ref.invalidate(chatHistoryFutureProvider);
  }*/

  /*static Future<void> clearAll(WidgetRef ref) async {
    await LocalStorage.deleteAllHiveAndSecureStorage();

    LocalStorage.clearAllRiverpod(ref);
  }*/

  //store secondary card id
  // static Future<void> setSecondaryCardId(String secondaryCardId) async {
  //   await _box.put(HiveConstants.secondaryCardIdKey, secondaryCardId);
  // }

  //get secondary card id
  // static String getSecondaryCardId() {
  //   String secondaryCardId =
  //       _box.get(HiveConstants.secondaryCardIdKey, defaultValue: '');
  //   return secondaryCardId;
  // }

  //set user type
  static Future<void> setUserType(UserType? userType) async {
    if (userType == null) {
      return;
    }
    log('setUserType: ${userType.name}');
    await _box.put(HiveConstants.userType, userType.name);
  }

  //get root user
  static UserType getUserType() {
    String userTypeString =
        _box.get(HiveConstants.userType, defaultValue: UserType.base.name);
    UserType userType = AccountRepository.getUserTypeFromString(userTypeString);
    return userType;
  }

  //getChatSessionId
  static String getChatSessionId() {
    String chatSessionId =
        _box.get(HiveConstants.chatSessionIdKey, defaultValue: '');
    return chatSessionId;
  }

  //setChatSessionId
  static Future<void> setChatSessionId(String chatSessionId) async {
    await _box.put(HiveConstants.chatSessionIdKey, chatSessionId);
  }

  static bool isRootUser() {
    UserType userType = getUserType();
    return userType == UserType.root;
  }

  static bool isBaseUser() {
    UserType userType = getUserType();
    return userType == UserType.base;
  }

  static bool isAuthorisedUser() {
    UserType userType = getUserType();
    return userType == UserType.authorised;
  }

  static DeviceAuthStatus getDeviceAuthStatus() {
    String deviceAuthStatus = _box.get(HiveConstants.deviceAuthStatusKey,
        defaultValue: DeviceAuthStatus.skip.name);
    return DeviceAuthStatus.values.firstWhere(
      (element) => element.name == deviceAuthStatus,
      orElse: () => DeviceAuthStatus.skip,
    );
  }

  static Future<void> setDeviceAuthStatus(
      DeviceAuthStatus deviceAuthStatus) async {
    await _box.put(HiveConstants.deviceAuthStatusKey, deviceAuthStatus.name);
  }
}
