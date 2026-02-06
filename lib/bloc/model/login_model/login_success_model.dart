import 'dart:convert';

class LoginSuccess {
  final bool status;
  final String message;
  final String token;
  final bool isSuperuser;
  final UserDetails userDetails;

  LoginSuccess({
    required this.status,
    required this.message,
    required this.token,
    required this.isSuperuser,
    required this.userDetails,
  });

  factory LoginSuccess.fromJson(Map<String, dynamic> json) {
    return LoginSuccess(
      status: json['status'] as bool,
      message: json['message'] as String,
      token: json['token'] as String,
      isSuperuser: json['is_superuser'] as bool,
      userDetails: UserDetails.fromJson(json['user_details']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'token': token,
      'is_superuser': isSuperuser,
      'user_details': userDetails.toJson(),
    };
  }

  @override
  String toString() {
    return 'LoginResponse(status: $status, message: $message, token: $token, isSuperuser: $isSuperuser, userDetails: $userDetails)';
  }
}

class UserDetails {
  final int id;
  final DateTime? lastLogin;
  final String name;
  final String phone;
  final String address;
  final String mail;
  final String username;
  final String password;
  final String passwordText;
  final int admin;
  final bool isAdmin;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic branch;

  UserDetails({
    required this.id,
    this.lastLogin,
    required this.name,
    required this.phone,
    required this.address,
    required this.mail,
    required this.username,
    required this.password,
    required this.passwordText,
    required this.admin,
    required this.isAdmin,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.branch,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      id: json['id'] as int,
      lastLogin: json['last_login'] != null
          ? DateTime.parse(json['last_login'])
          : null,
      name: json['name'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
      mail: json['mail'] as String,
      username: json['username'] as String,
      password: json['password'] as String,
      passwordText: json['password_text'] as String,
      admin: json['admin'] as int,
      isAdmin: json['is_admin'] as bool,
      isActive: json['is_active'] as bool,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      branch: json['branch'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'last_login': lastLogin?.toIso8601String(),
      'name': name,
      'phone': phone,
      'address': address,
      'mail': mail,
      'username': username,
      'password': password,
      'password_text': passwordText,
      'admin': admin,
      'is_admin': isAdmin,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'branch': branch,
    };
  }

  @override
  String toString() {
    return 'UserDetails(id: $id, name: $name, username: $username, mail: $mail)';
  }
}

// Helper function to parse the JSON response
LoginSuccess parseLoginResponse(String responseBody) {
  final Map<String, dynamic> parsed = json.decode(responseBody);
  return LoginSuccess.fromJson(parsed);
}