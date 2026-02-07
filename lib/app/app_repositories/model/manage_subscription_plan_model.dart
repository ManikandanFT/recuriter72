
class ManageSubscriptionPlan {
  final int id;
  final String name;
  final double price;
  final String timespan;
  final String statusBadge;
  final List<String> content;
  final String startDate;
  final String expiresOn;
  final String createdAt;
  final String updatedAt;

  ManageSubscriptionPlan({
    required this.id,
    required this.name,
    required this.price,
    required this.timespan,
    required this.statusBadge,
    required this.content,
    required this.startDate,
    required this.expiresOn,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ManageSubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return ManageSubscriptionPlan(
      id: json['id'],
      name: json['name'],
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      timespan: json['duration_months'],
      statusBadge: json["status_badge"],
      content: List<String>.from(json['content']),
      startDate: json['start_date'],
      expiresOn: json['expires_on'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}