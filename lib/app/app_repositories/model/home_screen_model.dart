// home_screen_models.dart
class HomeScreenResponse {
  final Summary summary;
  final List<JobPost> jobPosts;

  HomeScreenResponse({required this.summary, required this.jobPosts});

  factory HomeScreenResponse.fromJson(Map<String, dynamic> json) {
    return HomeScreenResponse(
      summary: Summary.fromJson(json['summary']),
      jobPosts: (json['jobPosts'] as List)
          .map((e) => JobPost.fromJson(e))
          .toList(),
    );
  }
}

class Summary {
  final int openJobPost;
  final int totalApplications;
  final int underReview;
  final int demoRequest;
  final int selectedForInterview;
  final int selectedCandidates;

  Summary({
    required this.openJobPost,
    required this.totalApplications,
    required this.underReview,
    required this.demoRequest,
    required this.selectedForInterview,
    required this.selectedCandidates,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      openJobPost: json['openJobPost'] ?? 0,
      totalApplications: json['totalApplications'] ?? 0,
      underReview: json['underReview'] ?? 0,
      demoRequest: json['demoRequest'] ?? 0,
      selectedForInterview: json['selectedForInterview'] ?? 0,
      selectedCandidates: json['selectedCandidates'] ?? 0,
    );
  }
}

class JobPost {
  final int jobPostId;
  final String jobRole;
  final String schoolName;
  final String schoolImage;
  final String pincode;
  final String endDate;
  final int postedDaysAgo;
  final String postedDate;
  final String jobStatus;
  final int totalApplications;
  final int inProgressApplications;

  JobPost({
    required this.jobPostId,
    required this.jobRole,
    required this.schoolName,
    required this.schoolImage,
    required this.pincode,
    required this.endDate,
    required this.postedDaysAgo,
    required this.postedDate,
    required this.jobStatus,
    required this.totalApplications,
    required this.inProgressApplications,
  });

  factory JobPost.fromJson(Map<String, dynamic> json) {
    return JobPost(
      jobPostId: json['job_post_id'],
      jobRole: json['job_role'] ?? '',
      schoolName: json['school_name'] ?? '',
      schoolImage: json['school_image'] ?? '',
      pincode: json['pincode'] ?? '',
      endDate: json['end_date'] ?? '',
      postedDaysAgo: json['posted_days_ago'] ?? 0,
      postedDate: json['posted_date'] ?? '',
      jobStatus: json['jobStatus'] ?? '',
      totalApplications: json['totalApplications'] ?? 0,
      inProgressApplications: json['inProgressApplications'] ?? 0,
    );
  }
}
