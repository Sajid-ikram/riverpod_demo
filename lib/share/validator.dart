import 'constants.dart';

class Validator {
  static final RegExp _regContainsNumber = RegExp(r'.*\d+.*');
  static final RegExp _regContainsLetter = RegExp(r'.*[a-zA-Z]+.*');

  static bool isAdult(DateTime? birthDate) {
    if (birthDate == null) return false;

    DateTime today = DateTime.now();
    int yearDiff = today.year - birthDate.year;
    int monthDiff = today.month - birthDate.month;
    int dayDiff = today.day - birthDate.day;

    return yearDiff > 18 || (yearDiff == 18 && (monthDiff > 0 || (monthDiff == 0 && dayDiff >= 0)));
  }

  static bool noNumberValidation(String value) {
    return !_regContainsNumber.hasMatch(value);
  }

  static bool isValidEmail({required String email}) {
    return RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(email);
  }

  static String? nameValidate({required String? name, String? errorMessage}) {
    if (name?.isEmpty == true) {
      return errorMessage ?? 'Please enter first name';
    } else if (!noNumberValidation(name ?? '')) {
      return AppConstants.nameCannotContainNumbers;
    } else {
      return null;
    }
  }

  static String? lastNameValidate({required String? name}) {
    if (name?.isEmpty == true) {
      return 'Please enter last name';
    } else if (!noNumberValidation(name ?? '')) {
      return AppConstants.nameCannotContainNumbers;
    } else {
      return null;
    }
  }

  static String? emptyValidate({
    required String? value,
    required String validationName,
  }) {
    if (value?.isEmpty == true) {
      return 'Please enter $validationName';
    } else {
      return null;
    }
  }

  static String? dateOfBirthValidate({required DateTime? dateOfBirth}) {
    if (dateOfBirth == null) {
      return 'Please enter date of birth';
    } else if (!isAdult(dateOfBirth)) {
      return 'Sorry, you must be 18 years or older to use this app';
    } else {
      return null;
    }
  }

  static String? emailValidate({required String? email}) {
    if (email?.isEmpty == true) {
      return AppErrorMessages.enterEmail;
    } else if (!isValidEmail(email: email ?? '')) {
      return 'Please enter your email address in the format: name@example.com';
    } else {
      return null;
    }
  }

  /// ✅ Password must contain at least one number and one letter, min 6 characters
  static String? passwordValidate({required String? password}) {
    if (password == null || password.isEmpty) {
      return 'Please enter your password';
    } else if (password.length < 6) {
      return 'Password must be at least 6 characters long';
    } else if (!_regContainsNumber.hasMatch(password)) {
      return 'Password must contain at least one number';
    } else if (!_regContainsLetter.hasMatch(password)) {
      return 'Password must contain at least one letter';
    } else {
      return null;
    }
  }

  /// ✅ Confirm password should match the password
  static String? confirmPasswordValidate({
    required String? password,
    required String? confirmPassword,
  }) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return 'Please confirm your password';
    } else if (password != confirmPassword) {
      return 'Passwords do not match';
    } else {
      return null;
    }
  }
}
