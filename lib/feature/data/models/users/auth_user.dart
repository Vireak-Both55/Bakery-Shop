class AuthUser {
  final String? id;
  final String email;
  final String password;

  AuthUser({this.id, required this.email, required this.password});

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json["id"],
      email: json["email"] ?? "",
      password: json["password"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id" : id,
      "email" : email,
      "password" : password
    };
  }
}
