class SchoolDetailsPutResponseModel {
  int? status;
  String? code;
  String? message;


  SchoolDetailsPutResponseModel({
    this.status,
    this.code,
    this.message,

  });

  factory SchoolDetailsPutResponseModel.fromJson(Map<String, dynamic> json) {
    return SchoolDetailsPutResponseModel(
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
