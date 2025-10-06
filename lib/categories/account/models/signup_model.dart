import 'package:finz/categories/account/models/user.dart';

class SignupResponseModel {
  final String message;
  final String idToken;
  final String refreshToken;
  final String expiresIn;
  final String uid;
  final User user;

  SignupResponseModel({
    required this.message,
    required this.idToken,
    required this.refreshToken,
    required this.expiresIn,
    required this.uid,
    required this.user,
  });

  factory SignupResponseModel.fromJson(Map<String, dynamic> json) {
    return SignupResponseModel(
      message: json['message'],
      idToken: json['id_token'],
      refreshToken: json['refresh_token'],
      expiresIn: json['expires_in'],
      uid: json['uid'],
      user: User.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'id_token': idToken,
      'refresh_token': refreshToken,
      'expires_in': expiresIn,
      'uid': uid,
      'user': user.toJson(),
    };
  }
}
