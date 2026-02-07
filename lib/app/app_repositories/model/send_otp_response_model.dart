class SendOtpResponseModel {
  final String status;
  final String message;
  final String? otp;
  final int? recruiterId;
  final String? phoneNumber;

  SendOtpResponseModel({
    required this.status,
    required this.message,
    this.otp,
    this.recruiterId,
    this.phoneNumber,
  });

  factory SendOtpResponseModel.fromJson(Map<String, dynamic> json) {
    return SendOtpResponseModel(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      otp: json['otp'],
      recruiterId: json['data']?['recruiter_id'],
      phoneNumber: json['data']?['phone_number'],
    );
  }

  factory SendOtpResponseModel.error(Map<String, dynamic> json) {
    return SendOtpResponseModel(
      status: 'Error',
      message: json['message'] ?? 'Something went wrong',
    );
  }
}
