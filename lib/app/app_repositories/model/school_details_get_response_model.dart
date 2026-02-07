class SchoolDetailsGetResponseModel {
  int? status;
  String? code;
  String? message;
  List<SchoolDetailsGetData>? data;

  SchoolDetailsGetResponseModel({
    this.status,
    this.code,
    this.message,
    this.data,
  });

  factory SchoolDetailsGetResponseModel.fromJson(Map<String, dynamic> json) {
    return SchoolDetailsGetResponseModel(
      status: json['status'],
      code: json['code'],
      message: json['message'],
      data: json['data'] != null
          ? (json['data'] as List)
          .map((e) => SchoolDetailsGetData.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'code': code,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class SchoolDetailsGetData {
  int? id;
  int? recruiterId;
  String? schoolImage;
  String? schoolName;
  String? schoolPhoneNumber;
  String? schoolEmail;
  String? schoolAddress;
  String? recruiterPlan;

  SchoolDetailsGetData({
    this.id,
    this.recruiterId,
    this.schoolImage,
    this.schoolName,
    this.schoolPhoneNumber,
    this.schoolEmail,
    this.schoolAddress,
    this.recruiterPlan,
  });

  factory SchoolDetailsGetData.fromJson(Map<String, dynamic> json) {
    return SchoolDetailsGetData(
      id: json['id'],
      recruiterId: json['recruiter_id'],
      schoolImage: json['school_image'],
      schoolName: json['school_name'],
      schoolPhoneNumber: json['school_phone_number'],
      schoolEmail: json['school_email'],
      schoolAddress: json['school_address'],
      recruiterPlan: json['recruiter_plan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'recruiter_id': recruiterId,
      'school_image': schoolImage,
      'school_name': schoolName,
      'school_phone_number': schoolPhoneNumber,
      'school_email': schoolEmail,
      'school_address': schoolAddress,
      'recruiter_plan': recruiterPlan,
    };
  }
}
