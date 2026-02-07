/// Model for Privacy Policy API response
class PrivacyPolicyResponse {
  final String status;
  final int code;
  final String message;
  final List<PrivacyPolicyItem> data;

  PrivacyPolicyResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.data,
  });

  factory PrivacyPolicyResponse.fromJson(Map<String, dynamic> json) {
    return PrivacyPolicyResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => PrivacyPolicyItem.fromJson(item))
              .toList() ??
          [],
    );
  }

  factory PrivacyPolicyResponse.error(Map<String, dynamic> json) {
    return PrivacyPolicyResponse(
      status: 'Error',
      code: json['code'] ?? 400,
      message: json['message'] ?? 'Unknown error',
      data: [],
    );
  }

  bool get isSuccess => status == 'Success';
}

class PrivacyPolicyItem {
  final int id;
  final String title;
  final String? description;
  final List<String> points;
  final String? content;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  PrivacyPolicyItem({
    required this.id,
    required this.title,
    this.description,
    required this.points,
    this.content,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PrivacyPolicyItem.fromJson(Map<String, dynamic> json) {
    // Handle points - can be list of strings or list with empty strings
    List<String> pointsList = [];
    if (json['points'] != null) {
      final rawPoints = json['points'] as List<dynamic>;
      pointsList = rawPoints
          .map((e) => e.toString())
          .where((e) => e.isNotEmpty)
          .toList();
    }

    return PrivacyPolicyItem(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'],
      points: pointsList,
      content: json['content'],
      status: json['status'] ?? 'active',
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
