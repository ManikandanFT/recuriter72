/// Model for Terms & Conditions API response
class TermsConditionsResponse {
  final String status;
  final int code;
  final String message;
  final List<TermsConditionItem> data;

  TermsConditionsResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.data,
  });

  factory TermsConditionsResponse.fromJson(Map<String, dynamic> json) {
    return TermsConditionsResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => TermsConditionItem.fromJson(item))
              .toList() ??
          [],
    );
  }

  factory TermsConditionsResponse.error(Map<String, dynamic> json) {
    return TermsConditionsResponse(
      status: 'Error',
      code: json['code'] ?? 400,
      message: json['message'] ?? 'Unknown error',
      data: [],
    );
  }
}

class TermsConditionItem {
  final int id;
  final String title;
  final String? description;
  final List<String> points;
  final String? content;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  TermsConditionItem({
    required this.id,
    required this.title,
    this.description,
    required this.points,
    this.content,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory TermsConditionItem.fromJson(Map<String, dynamic> json) {
    // Handle points - can be list of strings or list with empty strings
    List<String> pointsList = [];
    if (json['points'] != null) {
      final rawPoints = json['points'] as List<dynamic>;
      pointsList = rawPoints
          .map((e) => e.toString())
          .where((e) => e.isNotEmpty)
          .toList();
    }

    return TermsConditionItem(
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

/// Model for Accept Terms & Conditions API response
class AcceptTermsResponse {
  final String status;
  final int code;
  final String message;

  AcceptTermsResponse({
    required this.status,
    required this.code,
    required this.message,
  });

  factory AcceptTermsResponse.fromJson(Map<String, dynamic> json) {
    return AcceptTermsResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  factory AcceptTermsResponse.error(Map<String, dynamic> json) {
    return AcceptTermsResponse(
      status: 'Error',
      code: json['code'] ?? 400,
      message: json['message'] ?? 'Unknown error',
    );
  }

  bool get isSuccess => status == 'Success';
}
