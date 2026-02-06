class LoginFail {
  final bool status;
  final String message;

  LoginFail({
    required this.status,
    required this.message,
  });

  factory LoginFail.fromJson(Map<String, dynamic> json) {
    return LoginFail(
      status: json['status'] as bool,
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
    };
  }
}