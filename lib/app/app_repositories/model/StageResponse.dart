class StageResponse {
  final String stage;
  final Map<String, dynamic> details;
  final bool success;
  final String message;

  StageResponse({
    required this.stage,
    required this.details,
    required this.success,
    required this.message,
  });

  factory StageResponse.fromJson(Map<String, dynamic> json) {
    return StageResponse(
      stage: json['stage'] ?? '',
      details: json['details'] ?? {},
      success: json['success'] ?? true,
      message: json['message'] ?? '',
    );
  }

  factory StageResponse.fromError(Map<String, dynamic> json) {
    return StageResponse(
      stage: '',
      details: {},
      success: json['success'] ?? false,
      message: json['message'] ?? 'Something went wrong',
    );
  }
}
