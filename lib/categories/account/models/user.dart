class User {
  final String email;
  final String firstName;
  final String lastName;
  final String phone;
  final bool approvalStatus;
  final bool emailVerified;
  final bool mobileVerified;

  User({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.approvalStatus,
    required this.emailVerified,
    required this.mobileVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phone: json['phone'],
      approvalStatus: json['approval_status'],
      emailVerified: json['email_verified'],
      mobileVerified: json['mobile_verified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'approval_status': approvalStatus,
      'email_verified': emailVerified,
      'mobile_verified': mobileVerified,
    };
  }
}
