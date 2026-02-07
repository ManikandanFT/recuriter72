class SubscriptionPlan {
  final int id;
  final String name;
  final double price;
  final String timespan;
  final List<String> content;
  final PlanLimits limits;

  SubscriptionPlan({
    required this.id,
    required this.name,
    required this.price,
    required this.timespan,
    required this.content,
    required this.limits,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      id: json['id'],
      name: json['name'],
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      timespan: json['timespan'],
      content: List<String>.from(json['content']),
      limits: PlanLimits.fromJson(json['limits'] ?? {}),
    );
  }
}

class PlanLimits {
  final int? aiLimit;
  final int? applicantViews;
  final int? jobPostsPerMonth;
  final bool showContactDetails;

  PlanLimits({
    this.aiLimit,
    this.applicantViews,
    this.jobPostsPerMonth,
    required this.showContactDetails,
  });

  factory PlanLimits.fromJson(Map<String, dynamic> json) {
    return PlanLimits(
      aiLimit: json['ai_limit'],
      applicantViews: json['applicant_views'],
      jobPostsPerMonth: json['job_posts_per_month'],
      showContactDetails: json['show_contact_details'] ?? false,
    );
  }
}
