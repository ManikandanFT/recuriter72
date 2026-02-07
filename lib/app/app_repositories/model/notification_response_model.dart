class NotificationResponse {
  final String status;
  final int code;
  final List<NotificationItem> notifications;

  NotificationResponse({
    required this.status,
    required this.code,
    required this.notifications,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    return NotificationResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      notifications: json['notifications'] != null
          ? (json['notifications'] as List)
          .map((e) => NotificationItem.fromJson(e))
          .toList()
          : [],
    );
  }
}

class NotificationItem {
  final int id;
  final int userId;
  final int applicationId;
  final int? jobId;
  final String title;
  final String body;
  final String? classTitle;
  final int isRead;
  final DateTime createdAt;
  final String? profileImg;
  final String? userName;
  final NotificationDemoVideo? demoVideo;
  final String? userImage;

  NotificationItem({
    required this.id,
    required this.userId,
    required this.applicationId,
    required this.jobId,
    required this.title,
    required this.body,
    this.classTitle,
    required this.isRead,
    required this.createdAt,
    this.profileImg,
    this.userName,
    this.demoVideo,
    this.userImage,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      applicationId: json['application_id'] ?? 0,
      jobId: json['job_id'],
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      classTitle: json['class_title'],
      isRead: json['is_read'] ?? 0,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      profileImg: json['profile_img'],
      userName: json['user_name'],
      demoVideo: json['demo_video'] != null
          ? NotificationDemoVideo.fromJson(json['demo_video'])
          : null,
      userImage: json['user_image'],
    );
  }

  /// Check if this notification has a demo video
  bool get hasDemoVideo => demoVideo != null && demoVideo!.url.isNotEmpty;

  /// Check if this is a new job application notification
  bool get isNewJobApplication => title == "New Job Application Received";

  /// Check if this is a demo class uploaded notification
  bool get isDemoClassUploaded => title.contains("Demo Class Uploaded");
}

/// Demo video info from notification response
class NotificationDemoVideo {
  final String url;
  final String name;
  final String size;

  NotificationDemoVideo({
    required this.url,
    required this.name,
    required this.size,
  });

  factory NotificationDemoVideo.fromJson(Map<String, dynamic> json) {
    return NotificationDemoVideo(
      url: json['url'] ?? '',
      name: json['name'] ?? '',
      size: json['size'] ?? '',
    );
  }
}



class MarkReadResponse {
  final String status;
  final int code;
  final String message;

  MarkReadResponse({
    required this.status,
    required this.code,
    required this.message,
  });

  factory MarkReadResponse.fromJson(Map<String, dynamic> json) {
    return MarkReadResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
    );
  }
}

