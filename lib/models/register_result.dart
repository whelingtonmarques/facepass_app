class RegisterResult {
  final bool success;
  final String? userId;
  final String? message;
  final bool isError;

  RegisterResult({
    required this.success,
    this.userId,
    this.message,
    this.isError = false,
  });

  factory RegisterResult.fromJson(Map<String, dynamic> json) {
    return RegisterResult(
      success: json['success'] as bool? ?? false,
      userId: json['userId'] as String?,
      message: json['message'] as String?,
    );
  }

  factory RegisterResult.error(String message) {
    return RegisterResult(
      success: false,
      message: message,
      isError: true,
    );
  }
}
