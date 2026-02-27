class VerificationResult {
  final bool success;
  final String message;
  final double? confidence;

  VerificationResult({
    required this.success,
    required this.message,
    this.confidence,
  });

  factory VerificationResult.fromResponse(String responseBody) {
    return VerificationResult(
      success: true,
      message: responseBody,
      confidence: null,
    );
  }

  factory VerificationResult.error(String message) {
    return VerificationResult(
      success: false,
      message: message,
      confidence: null,
    );
  }
}
