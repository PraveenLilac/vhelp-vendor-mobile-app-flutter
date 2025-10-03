class LoginRequestModel {
  final String email;
  final String password;
  final String userType;

  LoginRequestModel({
    required this.email,
    required this.password,
    required this.userType,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
        'user_type': userType,
      };
}
