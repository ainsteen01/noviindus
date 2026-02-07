class PatientUpdate {
  final bool status;
  final String message;

  PatientUpdate({
    required this.status,
    required this.message,
  });

  factory PatientUpdate.fromJson(Map<String, dynamic> json) {
    return PatientUpdate(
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

  @override
  String toString() {
    return 'ApiResponse(status: $status, message: $message)';
  }
}