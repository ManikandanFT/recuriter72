class SearchJobModel {
  int? jobPostId;
  String? jobRole;
  String? createdAt;
  String? endDate;
  int? isClosed;
  String? schoolName;
  String? schoolImage;
  String? pincode;
  int? postedDaysAgo;
  String? postedDate;
  String? jobStatus;
  int? totalApplications;
  int? inProgressApplications;

  SearchJobModel({
    this.jobPostId,
    this.jobRole,
    this.createdAt,
    this.endDate,
    this.isClosed,
    this.schoolName,
    this.schoolImage,
    this.pincode,
    this.postedDaysAgo,
    this.postedDate,
    this.jobStatus,
    this.totalApplications,
    this.inProgressApplications,
  });

  factory SearchJobModel.fromJson(Map<String, dynamic> json) {
    return SearchJobModel(
      jobPostId: json['job_post_id'],
      jobRole: json['job_role'],
      createdAt: json['created_at'],
      endDate: json['end_date'],
      isClosed: json['is_closed'],
      schoolName: json['school_name'],
      schoolImage: json['school_image'],
      pincode: json['pincode'],
      postedDaysAgo: json['posted_days_ago'],
      postedDate: json['posted_date'],
      jobStatus: json['jobStatus'],
      totalApplications: json['totalApplications'],
      inProgressApplications: json['inProgressApplications'],
    );
  }
}
