class AdminSubscriptionPlan {
  final int id;
  final String name;
  final double price;
  final String timespan;
  final int durationMonths;
  final List<String> content;
  final PlanLimits limits;
  final String createdAt;
  final String updatedAt;

  AdminSubscriptionPlan({
    required this.id,
    required this.name,
    required this.price,
    required this.timespan,
    required this.durationMonths,
    required this.content,
    required this.limits,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AdminSubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return AdminSubscriptionPlan(
      id: json['id'],
      name: json['name'],
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      timespan: json['timespan'] ?? "",
      durationMonths: json['duration_months'] ?? 0,
      content: List<String>.from(json['content'] ?? []),
      limits: PlanLimits.fromJson(json['limits'] ?? {}),
      createdAt: json['created_at'] ?? "",
      updatedAt: json['updated_at'] ?? "",
    );
  }

  /// 🔹 Helpers (future use)
  bool get isFree => price == 0;
  bool get isUnlimited => limits.jobPostsPerMonth == null;
}



class PlanLimits {
  final int? aiLimit;
  final String? viewsType;
  final int? applicantViews;
  final int? jobPostsPerMonth;
  final bool showContactDetails;

  PlanLimits({
    this.aiLimit,
    this.viewsType,
    this.applicantViews,
    this.jobPostsPerMonth,
    required this.showContactDetails,
  });

  factory PlanLimits.fromJson(Map<String, dynamic> json) {
    return PlanLimits(
      aiLimit: json['ai_limit'],
      viewsType: json['views_type'],
      applicantViews: json['applicant_views'],
      jobPostsPerMonth: json['job_posts_per_month'],
      showContactDetails: json['show_contact_details'] ?? false,
    );
  }

  bool get unlimitedJobs => jobPostsPerMonth == null;
}

// class PlanLimits {
//   final int? aiLimit;
//   final String? viewsType;
//   final int? applicantViews;
//   final int? jobPostsPerMonth;
//   final bool showContactDetails;
//
//   PlanLimits({
//     this.aiLimit,
//     this.viewsType,
//     this.applicantViews,
//     this.jobPostsPerMonth,
//     required this.showContactDetails,
//   });
//
//   factory PlanLimits.fromJson(Map<String, dynamic> json) {
//     int? parseNullableInt(dynamic value) {
//       if (value == null) return null;
//       final v = value.toString().toLowerCase();
//       if (v == 'null' || v.isEmpty) return null;
//       return int.tryParse(v);
//     }
//
//     bool parseBool(dynamic value) {
//       if (value is bool) return value;
//       if (value is String) return value.toLowerCase() == 'true';
//       return false;
//     }
//
//     return PlanLimits(
//       aiLimit: parseNullableInt(json['ai_limit']),
//       viewsType: json['views_type'],
//       applicantViews: parseNullableInt(json['applicant_views']),
//       jobPostsPerMonth: parseNullableInt(json['job_posts_per_month']),
//       showContactDetails: parseBool(json['show_contact_details']),
//     );
//   }
//
//   bool get unlimitedJobs => jobPostsPerMonth == null;
// }
