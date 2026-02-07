class SchoolDetailsResponseModel {
  int? status;
  String? code;
  String? message;
  SchoolDetailsData? data;

  SchoolDetailsResponseModel({
    this.status,
    this.code,
    this.message,
    this.data,
  });

  factory SchoolDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    return SchoolDetailsResponseModel(
      status: json['status'],
      code: json['code'],
      message: json['message'],
      data: json['data'] != null
          ? SchoolDetailsData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'code': code,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class SchoolDetailsData {
  int? profileId;
  Recruiter? recruiter;


  SchoolDetailsData({this.profileId, this.recruiter});

  factory SchoolDetailsData.fromJson(Map<String, dynamic> json) {
    return SchoolDetailsData(
      profileId: json['profile_id'],
      recruiter: json['recruiter'] != null
          ? Recruiter.fromJson(json['recruiter'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile_id': profileId,
      'recruiter': recruiter?.toJson(),
    };
  }
}

class Recruiter {
  int? recruiterId;
  bool? isSchoolDetailsCompleted;

  Recruiter({this.recruiterId, this.isSchoolDetailsCompleted});

  factory Recruiter.fromJson(Map<String, dynamic> json) {
    return Recruiter(
      recruiterId: json['recruiter_id'],
      isSchoolDetailsCompleted: json['is_school_details_completed'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recruiter_id': recruiterId,
      'is_school_details_completed': isSchoolDetailsCompleted,
    };
  }
}





