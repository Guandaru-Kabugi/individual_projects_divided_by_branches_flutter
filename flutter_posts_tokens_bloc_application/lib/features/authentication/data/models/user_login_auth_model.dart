class UserLoginAuthModel {
  final String username;
  final String password;

  UserLoginAuthModel({required this.username, required this.password});

  Map<String, dynamic> toJson(){
    return {
      'username': username,
      'password': password,
    };
  }
}