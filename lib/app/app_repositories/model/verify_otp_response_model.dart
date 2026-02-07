class VerifyOtpResponseModel {
  final String status;
  final String message;
  final VerifyOtpData? data;
  final String? token;
  final String? otp;

  VerifyOtpResponseModel({
    required this.status,
    required this.message,
    this.data,
    this.token,
    this.otp,
  });

  factory VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpResponseModel(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null ? VerifyOtpData.fromJson(json['data']) : null,
      token: json['token'],
      otp: json['otp'], // ✅ Added this line
    );
  }

  factory VerifyOtpResponseModel.error(Map<String, dynamic> json) {
    return VerifyOtpResponseModel(
      status: 'Error',
      message: json['message'] ?? 'Unknown error',
    );
  }
}

class VerifyOtpData {
  final int recruiterId;
  final String phoneNumber;
  final bool isLogin;
  final bool isSchoolDetailsCompleted;
  final bool isTerms;

  VerifyOtpData({
    required this.recruiterId,
    required this.phoneNumber,
    required this.isLogin,
    required this.isSchoolDetailsCompleted,
    required this.isTerms,
  });

  factory VerifyOtpData.fromJson(Map<String, dynamic> json) {
    return VerifyOtpData(
      recruiterId: json['recruiter_id'] ?? 0,
      phoneNumber: json['phone_number'] ?? '',
      isLogin: json['is_login'] ?? false,
      isSchoolDetailsCompleted: json['is_school_details_completed'] ?? false,
      isTerms: json['is_terms'] ?? false,
    );
  }
}
