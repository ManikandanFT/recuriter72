class LogOutResponseModel {
  String? status;
  int? code;
  String? message;


  LogOutResponseModel({
    this.status,
    this.code,
    this.message,

  });

  factory LogOutResponseModel.fromJson(Map<String, dynamic> json) {
    return LogOutResponseModel(
      status: json['status'],
      code: json['code'],
      message: json['message'],

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'code': code,
      'message': message,

    };
  }
}