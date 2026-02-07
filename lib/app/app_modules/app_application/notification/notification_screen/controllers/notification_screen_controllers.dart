//
// ///AFTER ADDING PAGINATION .....
//
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
// import 'package:talent_force_recruiter/app/app_repositories/model/notification_response_model.dart';
// import 'package:talent_force_recruiter/app/app_repositories/firebase/crashlytics_service.dart';
// import 'dart:convert';
//
//
// class NotificationController extends GetxController {
//   var notifications = <Map<String, dynamic>>[].obs;
//
//   var isLoading = false.obs;
//   var isPaginationLoading = false.obs;
//   bool hasMoreData = true;
//
//   int limit = 7;
//   int offset = 0;
//
//   late ScrollController scrollController;
//
//   @override
//   void onInit() {
//     super.onInit();
//     CrashlyticsService.setScreen('NotificationScreen');
//     CrashlyticsService.log('NotificationScreen initialized');
//
//     scrollController = ScrollController();
//     scrollController.addListener(_scrollListener);
//
//     fetchNotifications();
//   }
//
//   /// 🔥 SCROLL LISTENER
//   void _scrollListener() {
//     if (!scrollController.hasClients) return;
//
//     if (scrollController.position.pixels >=
//         scrollController.position.maxScrollExtent - 200) {
//       if (!isPaginationLoading.value && hasMoreData) {
//         print("📜 SCROLL → LOAD MORE NOTIFICATIONS");
//         fetchNotifications(isLoadMore: true);
//       }
//     }
//   }
//
//   /// 🌐 API CALL WITH PAGINATION
//   Future<void> fetchNotifications({bool isLoadMore = false}) async {
//     if (isLoadMore && !hasMoreData) return;
//
//     try {
//       if (isLoadMore) {
//         isPaginationLoading.value = true;
//         CrashlyticsService.log('Loading more notifications: offset=$offset');
//       } else {
//         isLoading.value = true;
//         offset = 0;
//         hasMoreData = true;
//         notifications.clear();
//         CrashlyticsService.log('Fetching notifications: initial load');
//       }
//
//       print("🚀 API CALL → limit=$limit offset=$offset");
//
//       final response = await apiService.performGetRequest(
//         endPoint: ApiConstants.notification,
//         queryParams: {
//           "limit": limit.toString(),
//           "offset": offset.toString(),
//         },
//         successFromJson: (data) => data,
//         errorFromJson: (data) => data,
//       );
//
//       final notificationResponse =
//       NotificationResponse.fromJson(response);
//
//       final fetchedList =
//       notificationResponse.notifications.map((n) {
//         Map<String, dynamic> payloadData;
//         try {
//           payloadData = jsonDecode(n.body);
//         } catch (_) {
//           payloadData = {};
//         }
//
//         return {
//           "id": n.id,
//           "application_id": n.applicationId,
//           "title": n.title,
//           "message": n.body,
//           "date": formatDate(n.createdAt.toString()),
//           "payload": payloadData,
//           "isRead": n.isRead == 1,
//         };
//       }).toList();
//
//       print("✅ FETCHED ${fetchedList.length} ITEMS");
//       CrashlyticsService.log('Notifications fetched: ${fetchedList.length} items');
//
//       notifications.addAll(fetchedList);
//       offset = notifications.length;
//       hasMoreData = fetchedList.length == limit;
//
//       print("📦 TOTAL = ${notifications.length}");
//       print("📌 HAS MORE = $hasMoreData");
//     } catch (e, stack) {
//       print("❌ NOTIFICATION ERROR: $e");
//       CrashlyticsService.logApiError(
//         endpoint: ApiConstants.notification,
//         error: e,
//         stack: stack,
//       );
//     } finally {
//       isLoading.value = false;
//       isPaginationLoading.value = false;
//     }
//   }
//   void onNotificationTap(Map<String, dynamic> notification) {
//     final int? applicationId = notification["application_id"];
//
//     if (applicationId == null) {
//       print("❌ Notification tap: application_id is null");
//       CrashlyticsService.log('Notification tap failed: application_id is null');
//       CrashlyticsService.setCustomKey('notification_data', notification.toString());
//       return;
//     }
//
//     print("🔔 Notification tapped → application_id: $applicationId");
//     CrashlyticsService.log('Notification tapped: application_id=$applicationId');
//
//     try {
//       Get.toNamed(
//         AppRoutes.demoVideoScreen,
//         arguments: {
//           "fromNotification": true,
//           "application_id": applicationId,
//         },
//       );
//     } catch (e, stack) {
//       CrashlyticsService.recordError(e, stack, reason: 'Error navigating from notification screen');
//     }
//   }
//
//   // Future<void> markAllRead() async {
//   //   try {
//   //     final response = await apiService.performPostRequest(
//   //       endpoint: ApiConstants.notificationMarkRead,
//   //       requestBody: {},
//   //       successFromJson: (data) => MarkReadResponse.fromJson(data),
//   //       errorFromJson: (data) => MarkReadResponse.fromJson(data),
//   //     );
//   //
//   //     if (response.code == 200) {
//   //       print("✅ Notifications marked as read");
//   //
//   //     }
//   //   } catch (e) {
//   //     print("❌ MARK READ ERROR: $e");
//   //   }
//   // }
//
//   Future<void> markSingleRead(int notificationId) async {
//     try {
//       final response = await apiService.performPostRequest(
//         endpoint:
//         "${ApiConstants.notificationMarkRead}/$notificationId",
//         requestBody: {},
//         successFromJson: (data) => data,
//         errorFromJson: (data) => data,
//       );
//
//       if (response["code"] == 200) {
//         print("✅ Notification $notificationId marked as read");
//         CrashlyticsService.log('Notification marked as read: $notificationId');
//       }
//     } catch (e, stack) {
//       print("❌ SINGLE MARK READ ERROR: $e");
//       CrashlyticsService.logApiError(
//         endpoint: '${ApiConstants.notificationMarkRead}/$notificationId',
//         error: e,
//         stack: stack,
//       );
//     }
//   }
//
//
//
//
//   String formatDate(String date) {
//     final dt = DateTime.parse(date).toLocal();
//     final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
//     final minute = dt.minute.toString().padLeft(2, '0');
//     final period = dt.hour >= 12 ? "PM" : "AM";
//
//     return "${dt.day}-${dt.month}-${dt.year} | $hour:$minute $period";
//   }
//
//   @override
//   void onClose() {
//     scrollController.dispose();
//     super.onClose();
//   }
// }
// //===================================================================================
//
//
// // import 'package:get/get.dart';
// // import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// // import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
// // import 'package:talent_force_recruiter/app/app_repositories/model/notification_response_model.dart';
// // import 'dart:convert'; // ← Add this
// //
// // class NotificationController extends GetxController {
// //   var notifications = [].obs;
// //   var isLoading = false.obs;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     fetchNotifications();
// //   }
// //
// //   Future<void> fetchNotifications() async {
// //     try {
// //       isLoading.value = true;
// //
// //       // STEP 1: Get raw response as Map
// //       final response = await apiService.performGetRequest(
// //         endPoint: ApiConstants.notification,
// //         successFromJson: (data) => data,  // return raw map
// //         errorFromJson: (data) => data,
// //       );
// //
// //       print("RAW RESPONSE: $response");
// //
// //       // STEP 2: Convert to model manually
// //       final notificationResponse = NotificationResponse.fromJson(response);
// //       if (notificationResponse.code == 200) {
// //         notifications.value = notificationResponse.notifications.map((n) {
// //
// //           Map<String, dynamic> payloadData;
// //           try {
// //             payloadData = jsonDecode(n.body); // if n.body is JSON string
// //           } catch (_) {
// //             payloadData = {}; // fallback
// //           }
// //
// //           return {
// //             "id": n.id,
// //             "application_id": n.applicationId,
// //             "title": n.title,
// //             "message": n.body, // displayed text
// //             "date": formatDate(n.createdAt.toString()),
// //             "payload": payloadData, // store full JSON Map here
// //           };
// //         }).toList();
// //
// //
// //       }
// //     } catch (e) {
// //       print("❌ Error fetching notifications: $e");
// //     } finally {
// //       isLoading.value = false;
// //     }
// //   }
// //
// //
// //
// //   Future<void> markAllRead() async {
// //     try {
// //       final response = await apiService.performPostRequest(
// //         endpoint: ApiConstants.notificationMarkRead,
// //         requestBody: {},
// //         successFromJson: (data) => MarkReadResponse.fromJson(data),
// //         errorFromJson: (data) => MarkReadResponse.fromJson(data),
// //       );
// //
// //       if (response.code == 200) {
// //         fetchNotifications();
// //       }
// //     } catch (e) {
// //       print("❌ Error marking notifications: $e");
// //     }
// //   }
// //
// //
// //   String formatDate(String date) {
// //     final dt = DateTime.parse(date).toLocal(); // convert to IST
// //
// //     final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
// //     final minute = dt.minute.toString().padLeft(2, '0');
// //     final period = dt.hour >= 12 ? "PM" : "AM";
// //
// //     return "${dt.day}-${dt.month}-${dt.year} | $hour:$minute $period";
// //   }
// //
// //
// // }
//
//
// //STATIC LIST OF NOTIFICATIONS
//
// // import 'package:get/get.dart';
// // import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// //
// //
// // class NotificationController extends GetxController {
// //   var notifications = <Map<String, String>>[].obs;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     loadNotifications();
// //   }
// //
// //   void loadNotifications() {
// //     notifications.value = List.generate(12, (index) {
// //       return {
// //         'title': 'Hi User Name!',
// //         'message': 'Lorem Ipsum Dolor Sit Amet Consectetur Adipiscing Elit Consectetur Adipiscing Elit Lorem Ipsum Dolor Sit Amet Consectetur Adipiscing Elit Consectetur Adipiscing',
// //
// //         'date': '13 April, 2025 | 12:00 PM',
// //       };
// //     });
// //   }
// //}




import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/notification_response_model.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/applicant_model.dart';
import 'package:talent_force_recruiter/app/app_repositories/firebase/crashlytics_service.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/admin_subscription_plan/ActiveSubscriptionController.dart';

class NotificationController extends GetxController {
  var notifications = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var isPaginationLoading = false.obs;
  bool hasMoreData = true;

  int limit = 7;
  int offset = 0;

  late ScrollController scrollController;

  @override
  void onInit() {
    super.onInit();
    CrashlyticsService.setScreen('NotificationScreen');
    CrashlyticsService.log('NotificationScreen initialized');

    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);

    fetchNotifications();
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isPaginationLoading.value && hasMoreData) {
        print("📜 SCROLL → LOAD MORE NOTIFICATIONS");
        fetchNotifications(isLoadMore: true);
      }
    }
  }

  Future<void> fetchNotifications({bool isLoadMore = false}) async {
    if (isLoadMore && !hasMoreData) return;

    try {
      if (isLoadMore) {
        isPaginationLoading.value = true;
        CrashlyticsService.log('Loading more notifications: offset=$offset');
      } else {
        isLoading.value = true;
        offset = 0;
        hasMoreData = true;
        notifications.clear();
        CrashlyticsService.log('Fetching notifications: initial load');
      }

      print("🚀 API CALL → limit=$limit offset=$offset");

      final response = await apiService.performGetRequest(
        endPoint: ApiConstants.notification,
        queryParams: {
          "limit": limit.toString(),
          "offset": offset.toString(),
        },
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      final notificationResponse = NotificationResponse.fromJson(response);

      final fetchedList = notificationResponse.notifications.map((n) {
        return {
          "id": n.id,
          "application_id": n.applicationId,
          "job_id": n.jobId,
          "title": n.title,
          "message": n.body,
          "class_title": n.classTitle,
          "date": formatDate(n.createdAt.toString()),
          "isRead": n.isRead == 1,
          "user_name": n.userName,
          "user_image": n.userImage,
          "profile_img": n.profileImg,
          "demo_video": n.demoVideo != null
              ? {
                  "url": n.demoVideo!.url,
                  "name": n.demoVideo!.name,
                  "size": n.demoVideo!.size,
                }
              : null,
          "is_new_application": n.isNewJobApplication,
          "is_demo_uploaded": n.isDemoClassUploaded,
        };
      }).toList();

      print("✅ FETCHED ${fetchedList.length} ITEMS");

      CrashlyticsService.log('Notifications fetched: ${fetchedList.length} items');

      notifications.addAll(fetchedList);
      offset = notifications.length;
      hasMoreData = fetchedList.length == limit;

      print("📦 TOTAL = ${notifications.length}");
      print("📌 HAS MORE = $hasMoreData");
    } catch (e, stack) {
      print("❌ NOTIFICATION ERROR: $e");
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.notification,
        error: e,
        stack: stack,
      );
    } finally {
      isLoading.value = false;
      isPaginationLoading.value = false;
    }
  }

  void onNotificationTap(Map<String, dynamic> notification) {
    final int? applicationId = notification["application_id"];
    final int? jobId = notification["job_id"];
    final String title = notification["title"] ?? "";
    final bool isNewApplication = notification["is_new_application"] ?? false;
    final bool isDemoUploaded = notification["is_demo_uploaded"] ?? false;

    print("🔔 NOTIFICATION TAP:");
    print("   Application ID: $applicationId");
    print("   Job ID: $jobId");
    print("   Title: $title");
    print("   Is New Application: $isNewApplication");
    print("   Is Demo Uploaded: $isDemoUploaded");

    if (applicationId == null) {
      print("❌ application_id is null");
      CrashlyticsService.log('Notification tap failed: application_id is null');
      _showErrorSnackbar('Invalid notification data');
      return;
    }

    if (jobId == null) {
      print("❌ job_id is null");
      CrashlyticsService.log('Notification tap failed: job_id is null');
      _showErrorSnackbar('Invalid notification data');
      return;
    }

    // Mark notification as read
    final notificationId = notification["id"];
    if (notificationId != null) {
      markSingleRead(notificationId);
    }

    // Navigate based on notification type
    if (isNewApplication) {
      _navigateToApplicantDetail(applicationId, jobId);
    } else if (isDemoUploaded) {
      _navigateToDemoVideo(applicationId, jobId);
    } else {
      // Default: navigate to demo video screen with direct fetch
      _navigateToDemoVideo(applicationId, jobId);
    }
  }

  /// Get the active plan ID from ActiveSubscriptionController
  int? _getActivePlanId() {
    try {
      if (Get.isRegistered<ActiveSubscriptionController>()) {
        final activeSubCtrl = Get.find<ActiveSubscriptionController>();
        final planId = activeSubCtrl.activePlan.value?.id;
        print("📌 Active Plan ID: $planId");
        return planId;
      }
    } catch (e) {
      print("❌ Error getting active plan ID: $e");
    }
    return null;
  }

  /// Map current_status to the correct stage parameter for API
  String _mapCurrentStatusToStage(String currentStatus) {
    final status = currentStatus.toLowerCase().trim();
    switch (status) {
      case 'demo request':
      case 'demo_request':
      case 'demo requested':
        return 'demo request';
      case 'interview':
      case 'interview scheduled':
        return 'interview';
      case 'selected':
        return 'selected';
      case 'not selected':
      case 'not_selected':
      case 'rejected':
        return 'not selected';
      default:
        return 'all';
    }
  }

  /// Navigate directly to Applicant Detail page by fetching full data
  Future<void> _navigateToApplicantDetail(int applicationId, int jobId) async {
    try {
      print("🔔 Fetching applicant data for New Job Application...");
      print("   Application ID: $applicationId");
      print("   Job ID: $jobId");

      // Show loading indicator
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      // Get active plan ID
      final planId = _getActivePlanId();
      print("📌 Plan ID for navigation: $planId");

      // Step 1: Find applicant across all possible stages
      final result = await _findApplicantInAnyStage(applicationId, jobId);
      ApplicantModel? applicant = result.applicant;
      String resolvedStage = result.stage;

      // Step 2: If found, verify the stage from current_status
      if (applicant != null) {
        final currentStatus = applicant.currentStatus;
        print("📌 Applicant current_status: $currentStatus");

        // Map current_status to stage for UI purposes
        resolvedStage = _mapCurrentStatusToStage(currentStatus);
        print("📌 Mapped to stage: $resolvedStage");
      }

      // Close loading dialog
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (applicant != null) {
        print("✅ Found applicant: ${applicant.profile?.profile?.name}");
        print("✅ Current Status: ${applicant.currentStatus}");
        print("✅ Resolved Stage: $resolvedStage");

        // Navigate directly to all applicants detail page with planId
        Get.toNamed(
          AppRoutes.allApplicantsDetail,
          arguments: {
            'candidate': applicant,
            'jobId': jobId,
            'planId': planId,
            'sourceTab': 0,
            'fromNotification': true,
            'currentStage': resolvedStage,
          },
        );
      } else {
        // Only show error if applicant truly doesn't exist in any stage
        print("❌ Applicant not found in any stage");
        _showErrorSnackbar('Applicant not found');
      }
    } catch (e, stack) {
      // Close loading dialog if open
      if (Get.isDialogOpen == true) {
        Get.back();
      }
      CrashlyticsService.recordError(e, stack, reason: 'Error navigating to applicant detail');
      _showErrorSnackbar('Failed to load applicant data');
      print("❌ Exception: $e");
    }
  }

  /// Navigate directly to Demo Video page
  Future<void> _navigateToDemoVideo(int applicationId, int jobId) async {
    try {
      print("🔔 Opening Demo Video...");
      print("   Application ID: $applicationId");
      print("   Job ID: $jobId");

      // Get active plan ID
      final planId = _getActivePlanId();
      print("📌 Plan ID for demo video: $planId");

      // Navigate to demo video screen - it will fetch data internally
      Get.toNamed(
        AppRoutes.demoVideoScreen,
        arguments: {
          "fromNotification": true,
          "application_id": applicationId,
          "job_id": jobId,
          "planId": planId,
        },
      );
    } catch (e, stack) {
      CrashlyticsService.recordError(e, stack, reason: 'Error navigating to demo video');
      _showErrorSnackbar('Failed to load demo video');
      print("❌ Exception: $e");
    }
  }

  /// Fetch applicant by application_id from API
  /// Tries multiple stages to find the applicant
  Future<ApplicantModel?> _fetchApplicantByApplicationId(
      int applicationId,
      int jobId,
      String stage,
      ) async {
    try {
      final endpoint = "${ApiConstants.jobFilterStagesApplications}/$jobId"
          "?stage=${Uri.encodeComponent(stage)}"
          "&limit=100"
          "&offset=0";

      print("🚀 Fetching applicant from: $endpoint");

      final response = await apiService.performGetRequest(
        endPoint: endpoint,
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      if (response["status"] == "Success" && response["data"] != null) {
        final dataList = response["data"] as List;

        // Find the matching applicant
        for (var item in dataList) {
          if (item["application_id"] == applicationId) {
            print("✅ Found matching applicant in '$stage' stage");
            return ApplicantModel.fromJson(item);
          }
        }
      }

      print("⚠️ Applicant not found in '$stage' stage");
      return null;
    } catch (e, stack) {
      print("❌ Error fetching applicant: $e");
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.jobFilterStagesApplications,
        error: e,
        stack: stack,
      );
      return null;
    }
  }

  /// Try to find applicant across all possible stages
  Future<({ApplicantModel? applicant, String stage})> _findApplicantInAnyStage(
      int applicationId,
      int jobId,
      ) async {
    // List of stages to try in order
    const stages = ['all', 'demo request', 'interview', 'selected', 'Not Selected'];

    for (final stage in stages) {
      print("🔍 Trying stage: '$stage'...");
      final applicant = await _fetchApplicantByApplicationId(applicationId, jobId, stage);
      if (applicant != null) {
        return (applicant: applicant, stage: stage);
      }
    }

    return (applicant: null, stage: 'all');
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.8),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
      icon: const Icon(Icons.error_outline, color: Colors.white),
    );
  }

  Future<void> markSingleRead(int notificationId) async {
    try {
      final response = await apiService.performPostRequest(
        endpoint: "${ApiConstants.notificationMarkRead}/$notificationId",
        requestBody: {},
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      if (response["code"] == 200) {
        print("✅ Notification $notificationId marked as read");
      }
    } catch (e, stack) {
      print("❌ MARK READ ERROR: $e");
    }
  }

  String formatDate(String date) {
    final dt = DateTime.parse(date).toLocal(); // convert to IST

    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? "PM" : "AM";

    return "${dt.day}-${dt.month}-${dt.year} | $hour:$minute $period";
  }
  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}