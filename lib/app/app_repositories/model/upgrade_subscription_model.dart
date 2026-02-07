class UpgradeSummaryResponse {
  final String status;
  final int code;
  final String message;
  final UpgradeSummaryData data;

  UpgradeSummaryResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.data,
  });

  factory UpgradeSummaryResponse.fromJson(Map<String, dynamic> json) {
    return UpgradeSummaryResponse(
      status: json['status'],
      code: json['code'],
      message: json['message'],
      data: UpgradeSummaryData.fromJson(json['data']),
    );
  }
}

class UpgradeSummaryData {
  final String currentPlan;
  final int currentplanid;
  final String newPlan;
  final int newplanid;
  final PriceDetails priceDetails;
  final String currentPlanExpiry;
  final List<String> features;

  UpgradeSummaryData({
    required this.currentPlan,
    required this.currentplanid,
    required this.newPlan,
    required this.newplanid,
    required this.priceDetails,
    required this.currentPlanExpiry,
    required this.features,
  });

  factory UpgradeSummaryData.fromJson(Map<String, dynamic> json) {
    return UpgradeSummaryData(
      currentPlan: json['current_plan'],
      currentplanid: json['current_plan_id'],
      newPlan: json['new_plan'],
      newplanid: json['new_plan_id'],
      priceDetails: PriceDetails.fromJson(json['price_details']),
      currentPlanExpiry: json['current_plan_expiry'],
      features: List<String>.from(json['features']),
    );
  }
}

class PriceDetails {
  final double oldPlanPrice;
  final double newPlanPrice;
  final int remainingDays;
  final double creditAmount;
  final double finalPayable;

  PriceDetails({
    required this.oldPlanPrice,
    required this.newPlanPrice,
    required this.remainingDays,
    required this.creditAmount,
    required this.finalPayable,
  });

  factory PriceDetails.fromJson(Map<String, dynamic> json) {
    return PriceDetails(
      oldPlanPrice: (json['old_plan_price'] ?? 0).toDouble(),
      newPlanPrice: (json['new_plan_price'] ?? 0).toDouble(),
      remainingDays: json['remaining_days'] ?? 0,
      creditAmount: (json['credit_amount'] ?? 0).toDouble(),
      finalPayable: (json['final_payable'] ?? 0).toDouble(),
    );
  }
}
