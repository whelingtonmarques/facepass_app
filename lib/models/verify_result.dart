class VerifyResult {
  final bool access;
  final String? mode;
  final String? userName;
  final String? message;
  final bool isError;

  VerifyResult({
    required this.access,
    this.mode,
    this.userName,
    this.message,
    this.isError = false,
  });

  factory VerifyResult.fromJson(Map<String, dynamic> json) {
    return VerifyResult(
      access: json['access'] as bool? ?? false,
      mode: json['mode'] as String?,
      userName: json['userName'] as String?,
      message: json['message'] as String?,
    );
  }

  factory VerifyResult.error(String message) {
    return VerifyResult(
      access: false,
      message: message,
      isError: true,
    );
  }
}
