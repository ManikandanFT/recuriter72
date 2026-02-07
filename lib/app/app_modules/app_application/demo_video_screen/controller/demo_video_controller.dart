import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';
import 'package:video_player/video_player.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;
import '../../../../app_repositories/model/StageResponse.dart';
import '../../../../app_repositories/model/applicant_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../admin_subscription_plan/ActiveSubscriptionController.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import '../utils/demo_video_arguments.dart';
import 'package:talent_force_recruiter/app/app_utils/screen_capture_protection/screen_capture_protection_service.dart';

class DemoVideoController extends GetxController
    with ScreenCaptureProtectionMixin {
  // Lazy access - only get when needed and if exists
  ApplicantInformationController? get applicantInfoController {
    if (Get.isRegistered<ApplicantInformationController>()) {
      return Get.find<ApplicantInformationController>();
    }
    return null;
  }

  // Track if opened from notification
  bool isFromNotification = false;

  final dateController = TextEditingController();
  final timeController = TextEditingController();
  final modeController = TextEditingController();
  final linkController = TextEditingController();

  // In Person mode additional controllers
  final googleMapsLinkController = TextEditingController();
  final contactPersonNameController = TextEditingController();
  final contactPersonPhoneController = TextEditingController();

  final dateFocus = FocusNode();
  final timeFocus = FocusNode();
  final modeFocus = FocusNode();
  final linkFocus = FocusNode();

  // In Person mode additional focus nodes
  final googleMapsLinkFocus = FocusNode();
  final contactPersonNameFocus = FocusNode();
  final contactPersonPhoneFocus = FocusNode();

  final selectedMode = ''.obs;

  // RxBool isPlaying = false.obs;
  // late VideoPlayerController videoPlayerController;
  // RxBool isVideoInitialized = false.obs;
  // RxBool isMuted = false.obs;
  // RxDouble currentProgress = 0.0.obs;


  late VideoPlayerController videoPlayerController;

  final canViewContactInfo = false.obs;

  RxBool isPlaying = false.obs;
  var isInitialized = false.obs;
  var showControls = true.obs;
  var currentPosition = 0.0.obs;
  var isMuted = false.obs;


  String videoUrl = "";
  ApplicantModel? candidate;
  DemoClass? demoClass;

  // Notification-specific data (when opened from notification)
  String? notificationName;
  String? notificationProfileImg;
  int? notificationApplicationId;
  int? notificationJobId;

  RxBool isLoading = false.obs;

  // Interview status tracking
  RxBool isInterviewScheduled = false.obs;
  String? interviewStatusMessage;

  String apiDate = "";
  String apiTime = "";

  int jobId = 0;

  var activePlan = "".obs;

  int? activePlanId;

  String? currentStage;


  @override
  Future<void> onInit() async {
    super.onInit();
    enableScreenCaptureProtection();

    try {
      final args = Get.arguments;

      // 🔔 FROM NOTIFICATION
      if (args is Map && args["fromNotification"] == true) {
        isFromNotification = true;
        final applicationId = args["application_id"];
        final notifJobId = args["job_id"];
        final notifPlanId = args["planId"];

        print("🔔 Opened from Notification");
        print("📌 Application ID: $applicationId");
        print("📌 Job ID from notification: $notifJobId");
        print("📌 Plan ID from notification: $notifPlanId");

        if (notifJobId != null) {
          jobId = notifJobId;
          notificationJobId = notifJobId;
        }

        if (notifPlanId != null) {
          activePlanId = notifPlanId;
          print("✅ Using planId from notification: $activePlanId");
        } else {
          try {
            if (Get.isRegistered<ActiveSubscriptionController>()) {
              final activeSubCtrl = Get.find<ActiveSubscriptionController>();
              activePlanId = activeSubCtrl.activePlan.value?.id;
              print("✅ Using planId from ActiveSubscriptionController: $activePlanId");
            }
          } catch (e) {
            print("⚠️ Could not get planId from ActiveSubscriptionController: $e");
          }
        }

        resolveContactPermission();
        fetchFullApplicantData(applicationId);
        return;
      }

      // 🟢 NORMAL UI FLOW (already existing)
      final parsedArgs = DemoVideoArguments.fromGetArguments(args);

      jobId = parsedArgs.jobId;
      candidate = parsedArgs.candidate;
      demoClass = parsedArgs.demoClass;
      activePlan.value = parsedArgs.activePlan ?? '';
      videoUrl = demoClass?.demoVideo?.url ?? "";

      // ✅ FIX: Get planId from arguments and resolve permissions
      if (args is Map && args["planId"] != null) {
        activePlanId = args["planId"];
        print("✅ Using planId from arguments: $activePlanId");
      } else {
        // Fallback to ActiveSubscriptionController
        try {
          if (Get.isRegistered<ActiveSubscriptionController>()) {
            final activeSubCtrl = Get.find<ActiveSubscriptionController>();
            activePlanId = activeSubCtrl.activePlan.value?.id;
            print("✅ Using planId from ActiveSubscriptionController: $activePlanId");
          }
        } catch (e) {
          print("⚠️ Could not get planId from ActiveSubscriptionController: $e");
        }
      }

      // ✅ FIX: Call resolveContactPermission for normal flow too
      await resolveContactPermission();

      if (videoUrl.isNotEmpty) {
        initializeVideo();
      }
    } catch (e, stack) {
      print("❌ DemoVideoController init error: $e");
      print(stack);
    }
  }

  Future<void> resolveContactPermission() async {
    if (activePlanId == null) {
      print("⚠️ [DemoVideo] activePlanId null");
      canViewContactInfo.value = false;
      return;
    }

    try {
      if (!Get.isRegistered<adminSubscriptionPlansController>()) {
        print("⚠️ [DemoVideo] adminSubscriptionPlansController not registered");
        canViewContactInfo.value = false;
        return;
      }

      final adminCtrl = Get.find<adminSubscriptionPlansController>();

      if (!adminCtrl.isLoaded) {
        print("📌 [DemoVideo] Admin plans not loaded, fetching...");
        await adminCtrl.fetchAdminPlans();
      }

      final plan = adminCtrl.getPlanById(activePlanId!);

      if (plan == null) {
        print("⚠️ [DemoVideo] Plan not found: $activePlanId");
        canViewContactInfo.value = false;
        return;
      }

      canViewContactInfo.value = plan.limits.showContactDetails;

      print("🔐 [DemoVideo] canViewContactInfo = ${canViewContactInfo.value}");
      print("📌 [DemoVideo] Plan Name = ${plan.name}");
    } catch (e) {
      print("❌ [DemoVideo] resolveContactPermission error: $e");
      canViewContactInfo.value = false;
    }
  }





  Future<void> fetchFullApplicantData(int applicationId) async {
    try {
      isLoading.value = true;

      print("🚀 Step 1: Fetching demo class data...");

      // ============================================
      // 🎬 API 1: Get Demo Class (for video + job_id)
      // ============================================
      final demoResponse = await apiService.performGetRequest(
        endPoint: "/api/job-recruiter-demo-class",
        queryParams: {
          "application_id": applicationId.toString(),
        },
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      if (demoResponse["status"] != "Success" ||
          demoResponse["data"] == null ||
          demoResponse["data"].isEmpty) {
        showStyledErrorSnackBar("Demo video not available");
        return;
      }

      // Find matching demo data
      final demoList = demoResponse["data"] as List;
      Map<String, dynamic> demoJson = demoList[0];

      for (var item in demoList) {
        if (item["application_id"] == applicationId) {
          demoJson = item;
          break;
        }
      }

      // Store notification data
      notificationApplicationId = demoJson["application_id"];
      notificationJobId = demoJson["job_id"];
      jobId = notificationJobId ?? 0; // ← Store jobId for later use

      // Parse demo_class
      if (demoJson["demo_class"] != null) {
        demoClass = DemoClass.fromJson(demoJson["demo_class"]);
        videoUrl = demoClass?.demoVideo?.url ?? "";
      }

      // Parse interview_status
      if (demoJson["interview_status"] != null) {
        isInterviewScheduled.value =
            demoJson["interview_status"]["scheduled"] == true;
        interviewStatusMessage = demoJson["interview_status"]["message"];
      }

      print("✅ Demo class loaded");
      print("📌 Job ID: $jobId");
      print("📌 Video URL: $videoUrl");

      // ============================================
      // 👤 API 2: Get Full Profile Data
      // ============================================
      if (jobId == 0) {
        print("❌ Job ID not found, cannot fetch profile");
        return;
      }

      print("🚀 Step 2: Fetching full profile data...");

      // First try with "demo request" stage
      Map<String, dynamic>? profileJson = await _fetchProfileByStage(
        applicationId,
        jobId,
        "demo request"
      );

      // If not found in demo request, try with "all" stage
      if (profileJson == null) {
        print("⚠️ Not found in 'demo request' stage, trying 'all'...");
        profileJson = await _fetchProfileByStage(applicationId, jobId, "all");
      }

      // If still not found, try other stages
      if (profileJson == null) {
        print("⚠️ Not found in 'all' stage, trying 'interview'...");
        profileJson = await _fetchProfileByStage(applicationId, jobId, "interview");
      }

      if (profileJson == null) {
        print("⚠️ Not found in 'interview' stage, trying 'selected'...");
        profileJson = await _fetchProfileByStage(applicationId, jobId, "selected");
      }

      if (profileJson == null) {
        print("⚠️ Profile not found in any stage, continuing with demo data only");
        // Don't return - continue with video playback even if profile not found
      }

      if (profileJson != null) {
        print("🔍 Profile JSON Keys: ${profileJson.keys}");

        // ✅ Parse FULL ApplicantModel from profile API
        candidate = ApplicantModel.fromJson(profileJson);

        // Store the current stage
        currentStage = candidate?.currentStatus;

        // Store notification-specific data
        if (profileJson["profile"] != null) {
          notificationName = profileJson["profile"]["name"];
          String? imgUrl = profileJson["profile"]["profile_img"];
          if (imgUrl != null && imgUrl.isNotEmpty) {
            notificationProfileImg = imgUrl.replaceFirst("http://", "https://");
          }
        }

        print("✅ Full data loaded successfully:");
        print("📌 Name: $notificationName");
        print("📌 Email: ${candidate?.profile?.profile?.email}");
        print("📌 Phone: ${candidate?.profile?.profile?.phone}");
        print("📌 City: ${candidate?.profile?.address?.city}");
        print("📌 Current Stage: $currentStage");
        print("📌 Work Experience: ${candidate?.profile?.workExperience?.length ?? 0}");
        print("📌 Education: ${candidate?.profile?.education?.length ?? 0}");
        print("📌 Teaching: ${candidate?.profile?.teachingExperience != null}");
        print("📌 Salary: ${candidate?.profile?.expectedSalary != null}");
        print("📌 Languages: ${candidate?.profile?.languagesProficiency?.length ?? 0}");
      } else {
        print("⚠️ Profile data not available, continuing with demo video only");
      }

      // Initialize video if available
      if (videoUrl.isNotEmpty) {
        await initializeVideo();
      }

    } catch (e, stack) {
      print("❌ Error fetching applicant data: $e");
      print("Stack trace: $stack");
      showStyledErrorSnackBar("Failed to load applicant data");
    } finally {
      isLoading.value = false;
    }
  }

  /// Helper method to fetch profile by specific stage
  /// Returns the profile JSON if found, null otherwise
  Future<Map<String, dynamic>?> _fetchProfileByStage(
    int applicationId,
    int jobId,
    String stage,
  ) async {
    try {
      print("🔍 Fetching profile with stage='$stage'...");

      final profileResponse = await apiService.performGetRequest(
        endPoint: "/api/job-filter-stages-applications/$jobId",
        queryParams: {
          "stage": stage,
          "limit": "100",
          "offset": "0",
        },
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      if (profileResponse["status"] != "Success" ||
          profileResponse["data"] == null ||
          profileResponse["data"].isEmpty) {
        print("⚠️ No data in '$stage' stage");
        return null;
      }

      // Find matching profile by application_id
      final profileList = profileResponse["data"] as List;

      for (var item in profileList) {
        if (item["application_id"] == applicationId) {
          print("✅ Found profile in '$stage' stage");
          return item;
        }
      }

      print("⚠️ Application not found in '$stage' stage list");
      return null;
    } catch (e) {
      print("❌ Error fetching profile for stage '$stage': $e");
      return null;
    }
  }

  // Keep the old method for backward compatibility (if needed elsewhere)
  Future<void> fetchDemoByApplicationId(int applicationId) async {
    // Just call the new method
    await fetchFullApplicantData(applicationId);
  }


  // Future<void> fetchDemoByApplicationId(int applicationId) async {
  //   try {
  //     isLoading.value = true;
  //
  //     print("🚀 Calling demo API for application_id = $applicationId");
  //
  //     final response = await apiService.performGetRequest(
  //       endPoint: "/api/job-recruiter-demo-class",
  //       queryParams: {
  //         "application_id": applicationId.toString(),
  //       },
  //       successFromJson: (json) => json,
  //       errorFromJson: (json) => json,
  //     );
  //
  //     if (response["status"] == "Success" &&
  //         response["data"] != null &&
  //         response["data"].isNotEmpty) {
  //
  //       // Find the matching demo by application_id
  //       final dataList = response["data"] as List;
  //       Map<String, dynamic> demoJson = dataList[0];
  //
  //       for (var item in dataList) {
  //         if (item["application_id"] == applicationId) {
  //           demoJson = item;
  //           break;
  //         }
  //       }
  //
  //       print("🔍 Raw Demo JSON Keys: ${demoJson.keys}");
  //
  //       // ✅ STEP 1: Store basic notification data
  //       notificationApplicationId = demoJson["application_id"];
  //       notificationJobId = demoJson["job_id"];
  //
  //       // Extract name from profile
  //       if (demoJson["profile"] != null) {
  //         notificationName = demoJson["profile"]["name"];
  //
  //         // Handle profile image
  //         String? imgUrl = demoJson["profile"]["profile_img"];
  //         if (imgUrl != null && imgUrl.isNotEmpty) {
  //           notificationProfileImg = imgUrl.replaceFirst("http://", "https://");
  //         }
  //       }
  //
  //       // ✅ STEP 2: Parse the FULL ApplicantModel using fromJson
  //       // API structure is ALREADY matching our model!
  //       candidate = ApplicantModel.fromJson(demoJson);
  //
  //       // ✅ STEP 3: Parse demo_class separately
  //       if (demoJson["demo_class"] != null) {
  //         demoClass = DemoClass.fromJson(demoJson["demo_class"]);
  //       }
  //
  //       videoUrl = demoClass?.demoVideo?.url ?? "";
  //
  //       // ✅ STEP 4: Parse interview_status (if available)
  //       if (demoJson["interview_status"] != null) {
  //         isInterviewScheduled.value =
  //             demoJson["interview_status"]["scheduled"] == true;
  //         interviewStatusMessage = demoJson["interview_status"]["message"];
  //       }
  //
  //       // ✅ STEP 5: Debug print to verify everything loaded
  //       print("✅ Data loaded successfully:");
  //       print("📌 Name: $notificationName");
  //       print("📌 Email: ${candidate?.profile?.profile?.email}");
  //       print("📌 Phone: ${candidate?.profile?.profile?.phone}");
  //       print("📌 City: ${candidate?.profile?.address?.city}");
  //       print("📌 Work Experience: ${candidate?.profile?.workExperience?.length ?? 0}");
  //       print("📌 Education: ${candidate?.profile?.education?.length ?? 0}");
  //       print("📌 Video URL: $videoUrl");
  //       print("📌 Interview Scheduled: ${isInterviewScheduled.value}");
  //
  //       if (videoUrl.isNotEmpty) {
  //         await initializeVideo();
  //       }
  //     } else {
  //       showStyledErrorSnackBar("Demo video not available");
  //     }
  //   } catch (e, stack) {
  //     print("❌ Demo API Error: $e");
  //     print("Stack trace: $stack");
  //     showStyledErrorSnackBar("Failed to load demo video");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  // Future<void> fetchDemoByApplicationId(int applicationId) async {
  //   try {
  //     isLoading.value = true;
  //
  //     print("🚀 Calling demo API for application_id = $applicationId");
  //
  //     final response = await apiService.performGetRequest(
  //       endPoint: "/api/job-recruiter-demo-class",
  //       queryParams: {
  //         "application_id": applicationId.toString(),
  //       },
  //       successFromJson: (json) => json,
  //       errorFromJson: (json) => json,
  //     );
  //
  //     if (response["status"] == "Success" &&
  //         response["data"] != null &&
  //         response["data"].isNotEmpty) {
  //
  //       // Find the matching demo by application_id, or use first item
  //       final dataList = response["data"] as List;
  //       Map<String, dynamic> demoJson = dataList[0]; // Default to first item
  //
  //       for (var item in dataList) {
  //         if (item["application_id"] == applicationId) {
  //           demoJson = item;
  //           break;
  //         }
  //       }
  //
  //       // Parse the full ApplicantModel from the API response
  //       candidate = ApplicantModel.fromJson(demoJson);
  //
  //       // Parse demo_class - it can be nested or at top level
  //       if (demoJson["demo_class"] != null) {
  //         // Nested structure: demo_class contains class_title and demo_video
  //         demoClass = DemoClass.fromJson(demoJson["demo_class"]);
  //       } else {
  //         // Flat structure: class_title and demo_video at top level
  //         demoClass = DemoClass.fromJson(demoJson);
  //       }
  //       videoUrl = demoClass?.demoVideo?.url ?? "";
  //
  //       // Capture notification-specific data from profile
  //       notificationName = demoJson["profile"]?["name"] ?? demoJson["name"];
  //       notificationApplicationId = demoJson["application_id"];
  //       notificationJobId = demoJson["job_id"];
  //
  //       // Handle profile_img which can be nested in profile or at top level
  //       String? imgUrl;
  //       if (demoJson["profile"]?["profile_img"] != null) {
  //         final profileImg = demoJson["profile"]["profile_img"];
  //         if (profileImg is Map) {
  //           imgUrl = profileImg["url"];
  //         } else if (profileImg is String) {
  //           imgUrl = profileImg;
  //         }
  //       } else if (demoJson["profile_img"] != null) {
  //         if (demoJson["profile_img"] is Map) {
  //           imgUrl = demoJson["profile_img"]["url"];
  //         } else if (demoJson["profile_img"] is String) {
  //           imgUrl = demoJson["profile_img"];
  //         }
  //       }
  //       // Convert HTTP to HTTPS for secure image loading
  //       if (imgUrl != null && imgUrl.isNotEmpty) {
  //         notificationProfileImg = imgUrl.replaceFirst("http://", "https://");
  //       }
  //
  //       // Parse interview_status
  //       if (demoJson["interview_status"] != null) {
  //         isInterviewScheduled.value = demoJson["interview_status"]["scheduled"] == true;
  //         interviewStatusMessage = demoJson["interview_status"]["message"];
  //       }
  //
  //       print("🎬 Demo Video URL: $videoUrl");
  //       print("📌 Notification Name: $notificationName");
  //       print("📌 Notification Profile Img: $notificationProfileImg");
  //       print("📌 Notification Application ID: $notificationApplicationId");
  //       print("📌 Interview Scheduled: ${isInterviewScheduled.value}");
  //       print("📌 Interview Status Message: $interviewStatusMessage");
  //       print("📌 Candidate Loaded: ${candidate != null}");
  //       print("📌 Profile Data: ${candidate?.profile != null}");
  //
  //       if (videoUrl.isNotEmpty) {
  //         await initializeVideo();
  //       }
  //     } else {
  //       showStyledErrorSnackBar("Demo video not available");
  //     }
  //   } catch (e) {
  //     print("❌ Demo API Error: $e");
  //     showStyledErrorSnackBar("Failed to load demo video");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  // Helper method to calculate work experience duration
  String calculateDuration(WorkExperience exp) {
    int getMonthNumber(String? month) {
      if (month == null || month.isEmpty) {
        return 1;
      }
      try {
        return DateFormat('MMMM').parse(month).month;
      } catch (e) {
        return 1;
      }
    }

    final start = DateTime(
      exp.fromYear,
      getMonthNumber(exp.fromMonth),
    );

    final end = exp.isPresent == 1
        ? DateTime.now()
        : DateTime(
            exp.toYear,
            getMonthNumber(exp.toMonth),
          );

    int years = end.year - start.year;
    int months = end.month - start.month;

    if (months < 0) {
      years -= 1;
      months += 12;
    }

    if (years < 0) years = 0;

    return "$years yrs $months mon";
  }


  Future<void> notseletedrequestDemo() async {
    // Get application ID from candidate or notification data
    final applicationId = candidate?.applicationId ?? notificationApplicationId;

    if (applicationId == null) {
      debugPrint("Application ID not available for not selected");
      return;
    }

    isLoading.value = true;
    try {
      final response = await apiService.performPostRequest<StageResponse>(
        endpoint: '/api/recruiter/application/$applicationId/stage',
        requestBody: {
          "stage": "Not Selected",
          "details": {
            "previousStage": "Demo Request",
            "message": "Your demo was not selected",
          },
        },
        successFromJson: (json) => StageResponse.fromJson(json),
        errorFromJson: (json) => StageResponse.fromError(json),
      );

      if (response.success) {
        Get.snackbar('Success', response.message);

        // Use jobId from normal flow or notification flow
        final effectiveJobId = jobId != 0 ? jobId : (notificationJobId ?? 0);

        Get.delete<DemoVideoController>();

        if (isFromNotification) {
          // Coming from notification - go to home or application info
          Get.offAllNamed(AppRoutes.homeScreen);
        } else {
          // Normal flow
          Get.delete<ApplicantInformationController>();
          Get.offNamed(
            AppRoutes.applicationinformation,
            arguments: {
              'jobId':
              effectiveJobId, 'selectedTab': 4
            },
          );
        }
      } else {
        print("❌ notseletedrequestDemo Error: ${response.message}");
        Get.snackbar('Error', response.message);
      }
    } catch (e, stack) {
      print("❌ notseletedrequestDemo Exception: $e");
      print(stack);
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> scheduleInterview() async {
    // Get application ID from candidate or notification data
    final applicationId = candidate?.applicationId ?? notificationApplicationId;

    // Check if application ID is available
    if (applicationId == null) {
      debugPrint("Application ID not available");
      return;
    }

    isLoading.value = true;

    // Build payload based on interview mode
    final Map<String, dynamic> payload;

    if (selectedMode.value == "Online") {
      // Online mode: only send link field
      payload = {
        "interview_date": apiDate,
        "interview_time": apiTime,
        "mode": selectedMode.value,
        "link_or_address": linkController.text,
      };
    } else {
      // In Person mode: send address with google maps link and contact person details
      payload = {
        "interview_date": apiDate,
        "interview_time": apiTime,
        "mode": selectedMode.value,
        "link_or_address": linkController.text,
        "google_maps_link": googleMapsLinkController.text,
        "contact_person_name": contactPersonNameController.text,
        "contact_person_phone": contactPersonPhoneController.text,
      };
    }

    print("🟢 Schedule Interview Payload: $payload");
    print("🟢 Endpoint: /api/interviews-schedule/$applicationId");

    try {
      final response = await apiService
          .performPostRequest<Map<String, dynamic>>(
        endpoint: '/api/interviews-schedule/$applicationId',
        requestBody: payload,
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      print("🔵 API Response: $response");
      print(" 🔵  • send Plan name: ${activePlan.value}");



      if (response["status"] == "Success") {
        Get.back(); // close dialog

        // Use jobId from normal flow or notification flow
        final effectiveJobId = jobId != 0 ? jobId : (notificationJobId ?? 0);

        print(" 🔵 Schedule Success - isFromNotification: $isFromNotification");
        print(" 🔵 Effective Job ID: $effectiveJobId");

        if (isFromNotification) {
          // Coming from notification - clean navigation to home
          Get.delete<DemoVideoController>();
          Get.offNamed(
            AppRoutes.applicationinformation,
            arguments: {
              'jobId': effectiveJobId,
              'selectedTab': 2,
              'planId': activePlanId,
            },
          );
        } else {
          // Normal flow - go back to application info
          Get.delete<DemoVideoController>();

          if (Get.isRegistered<ApplicantInformationController>()) {
            final applicantController =
            Get.find<ApplicantInformationController>();

            // 🔥 Update existing controller state
            applicantController.jobId = effectiveJobId;
            applicantController.selectedTab.value = 2; // Interview tab
            applicantController.activePlan.value = activePlan.value;

            print(" 🔵 Updated Tab: ${applicantController.selectedTab.value}");
            print(" 🔵 Updated Plan: ${applicantController.activePlan.value}");

            // 🔁 Navigate WITHOUT rebuilding controller
            Get.until((route) =>
            route.settings.name == AppRoutes.applicationinformation);
          } else {
            // Fallback navigation
            Get.offNamed(
              AppRoutes.applicationinformation,
              arguments: {
                'jobId': effectiveJobId,
                'selectedTab': 2,
                'planId': activePlanId,
              },
            );
          }
        }
      }


      // if (response["status"] == "Success") {
      //   Get.back(); // Close dialog
      //   // Get.delete<ApplicantInformationController>();
      //   Get.delete<DemoVideoController>();
      //   print(" 🔵  • send Plan name: ${activePlan.value}");
      //   Get.offNamed(
      //     AppRoutes.applicationinformation,
      //     arguments: {
      //       'jobId': jobId,
      //       'candidate': candidate,
      //       'selectedTab': 2,
      //       'activePlan': activePlan.value.toString()
      //     },
      //   );

      // showStyledErrorSnackBar(response["message"] ?? "Interview scheduled successfully");
      // Navigate after successful scheduling
      // applicantInfoController.selectedTab.value = 2;
      // Get.back(); // Close dialog
      // Get.back(); // Close DemoVideoView
      else {
        // showStyledErrorSnackBar(response["message"] ?? "Failed to schedule interview");
        // Debugprint(response["message"] ?? "Failed to schedule interview");
        debugPrint(response["message"]);
      }
    } catch (e) {
      print("🔴 Schedule Interview Error: $e");
      // showStyledErrorSnackBar("Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> initializeVideo() async {
    try {
      videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(videoUrl.replaceFirst("http://", "https://")),
      );

      await videoPlayerController.initialize();
      isInitialized.value = true;

      // videoPlayerController.play();
      // isPlaying.value = true; // 🔥 IMPORTANT

      videoPlayerController.addListener(() {
        if (!videoPlayerController.value.isInitialized) return;

        // Only update isPlaying when it actually changes to avoid unnecessary rebuilds
        final currentlyPlaying = videoPlayerController.value.isPlaying;
        if (isPlaying.value != currentlyPlaying) {
          isPlaying.value = currentlyPlaying;
        }

        // Note: currentPosition is no longer updated here
        // The UI now uses ValueListenableBuilder directly on videoController for smooth slider updates
      });

    } catch (e) {
      debugPrint("❌ Video init error: $e");
      isInitialized.value = false;
    }
  }

  Timer? _controlsTimer;

  void toggleControls() {
    if (!isInitialized.value) return;

    showControls.value = !showControls.value;

    // Cancel any existing timer
    _controlsTimer?.cancel();

    // Auto-hide controls after 3 seconds if showing
    if (showControls.value) {
      _controlsTimer = Timer(const Duration(seconds: 3), () {
        if (showControls.isTrue) {
          showControls.value = false;
        }
      });
    }
  }

  void togglePlayPause() {
    if (!isInitialized.value) return;

    if (videoPlayerController.value.isPlaying) {
      videoPlayerController.pause();
    } else {
      videoPlayerController.play();
    }
    // update();
  }

  void seekForward() {
    if (!isInitialized.value) return;

    final current = videoPlayerController.value.position;
    final duration = videoPlayerController.value.duration;
    final newPosition = current + const Duration(seconds: 10);

    videoPlayerController.seekTo(
      newPosition < duration ? newPosition : duration,
    );
  }

  void seekBackward() {
    if (!isInitialized.value) return;

    final current = videoPlayerController.value.position;
    final newPosition = current - const Duration(seconds: 10);

    videoPlayerController.seekTo(
      newPosition > Duration.zero ? newPosition : Duration.zero,
    );
  }

  void toggleMute() {
    if (!isInitialized.value) return;

    isMuted.value = !isMuted.value;
    videoPlayerController.setVolume(isMuted.value ? 0 : 1);
    update();
  }


  // void play() {
  //   videoPlayerController.play();
  // }
  //
  // void pause() {
  //   videoPlayerController.pause();
  // }



  // void disposeVideo() {
  //   if (isInitialized.value) {
  //     videoPlayerController.pause();
  //     videoPlayerController.dispose();
  //     isInitialized.value = false;
  //   }
  // }

  @override
  void onClose() {
    // Cancel controls auto-hide timer
    _controlsTimer?.cancel();
    // Disable screen capture protection when leaving the screen
    disableScreenCaptureProtection();
    if (isInitialized.value) {
      videoPlayerController.pause();
      videoPlayerController.dispose();
    }
    super.onClose();
  }


  // @override
  // void onClose() {
  //   videoPlayerController.dispose();
  //   dateController.dispose();
  //   timeController.dispose();
  //   modeController.dispose();
  //   linkController.dispose();
  //   dateFocus.dispose();
  //   timeFocus.dispose();
  //   modeFocus.dispose();
  //   linkFocus.dispose();
  //   super.onClose();
  // }

  ///  ---- Custom Rounded Date Picker ----
  Future<void> pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2050),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      builder: (context, child) {
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 350, maxHeight: 500),
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(
                  primary: AppColors.primary,
                  onPrimary: Colors.white,
                  onSurface: AppColors.text,
                  surface: AppColors.whiteColor,
                ),
                dialogBackgroundColor: AppColors.whiteColor,
                datePickerTheme: DatePickerThemeData(
                  backgroundColor: AppColors.whiteColor,
                  surfaceTintColor: Colors.transparent,
                  headerBackgroundColor: AppColors.primary,
                  headerForegroundColor: Colors.white,
                  headerHeadlineStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: AppFonts.urbanist,
                  ),
                  headerHelpStyle: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    fontFamily: AppFonts.urbanist,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  dayBackgroundColor: MaterialStateProperty.resolveWith((
                      states,
                      ) {
                    if (states.contains(MaterialState.selected)) {
                      return AppColors.primary;
                    }
                    return Colors.transparent;
                  }),
                  dayForegroundColor: MaterialStateProperty.resolveWith((
                      states,
                      ) {
                    if (states.contains(MaterialState.selected)) {
                      return Colors.white;
                    }
                    return AppColors.text;
                  }),
                  dividerColor: Colors.transparent,
                  elevation: 0,
                  weekdayStyle: TextStyle(
                    fontFamily: AppFonts.urbanist,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                  dayStyle: TextStyle(
                    fontFamily: AppFonts.urbanist,
                    color: AppColors.text,
                  ),
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    textStyle: const TextStyle(
                      fontFamily: AppFonts.urbanist,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              child: child!,
            ),
          ),
        );
      },
    );

    if (pickedDate != null) {
      dateController.text =
      "${pickedDate.day.toString().padLeft(2, '0')}-"
          "${pickedDate.month.toString().padLeft(2, '0')}-"
          "${pickedDate.year}";

      // API format yyyy-MM-dd
      apiDate = DateFormat("yyyy-MM-dd").format(pickedDate);

      print("📅 Picked Date (UI): ${dateController.text}");
      print("📅 Picked Date (API): $apiDate");
    }

    // if (pickedDate != null) {
    //   dateController.text =
    //   "${pickedDate.day.toString().padLeft(2, '0')}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.year}";
    // }
  }

  ///  ---- Custom Circular Time Picker
  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay initialTime = TimeOfDay.now();

    final TimeOfDay? picked = await showDialog<TimeOfDay>(
      context: context,
      builder: (BuildContext context) {
        return CustomCircularTimePicker(initialTime: initialTime);
      },
    );

    if (picked != null) {
      // Display in UI (12-hour format)
      timeController.text = picked.format(context);

      // Convert to 24-hour format for API
      final now = DateTime.now();
      final dateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );

      apiTime = DateFormat("HH:mm").format(dateTime);

      print("⏰ Picked Time (UI): ${timeController.text}");
      print("⏰ Picked Time (API): $apiTime");
    }
  }

  bool canShowContactInfo() {
    return canViewContactInfo.value;
  }

  void cancel() {
    Get.back();
  }
}

///  Custom Circular Time Picker Widget with Hour/Minute Toggle
class CustomCircularTimePicker extends StatefulWidget {
  final TimeOfDay initialTime;

  const CustomCircularTimePicker({Key? key, required this.initialTime})
      : super(key: key);

  @override
  State<CustomCircularTimePicker> createState() =>
      _CustomCircularTimePickerState();
}

class _CustomCircularTimePickerState extends State<CustomCircularTimePicker> {
  late int selectedHour;
  late int selectedMinute;
  late bool isPM;
  bool isSelectingHour = true;

  @override
  void initState() {
    super.initState();
    selectedHour = widget.initialTime.hourOfPeriod == 0
        ? 12
        : widget.initialTime.hourOfPeriod;
    selectedMinute = widget.initialTime.minute;
    isPM = widget.initialTime.period == DayPeriod.pm;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 350, maxHeight: 460),
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // "Select Time" Text on LEFT
                    const AppCustomTextWidget(
                      text: AppStrings.selectTime,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.whiteColor,
                    ),

                    const SizedBox(height: 8),
                    // Time Display with AM/PM on right
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Hour:Minute on left
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            // Hour - Clickable
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isSelectingHour = true;
                                });
                              },
                              child: Text(
                                selectedHour.toString().padLeft(2, '0'),
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w300,
                                  color: isSelectingHour
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.5),
                                  fontFamily: AppFonts.urbanist,
                                ),
                              ),
                            ),
                            const Text(
                              ':',
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                                fontFamily: AppFonts.urbanist,
                              ),
                            ),
                            // Minute - Clickable
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isSelectingHour = false;
                                });
                              },
                              child: Text(
                                selectedMinute.toString().padLeft(2, '0'),
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w300,
                                  color: !isSelectingHour
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.5),
                                  fontFamily: AppFonts.urbanist,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // AM/PM on right
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isPM = false;
                                });
                              },
                              child: Text(
                                'AM',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: !isPM
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.5),
                                  fontFamily: AppFonts.urbanist,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isPM = true;
                                });
                              },
                              child: Text(
                                'PM',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isPM
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.5),
                                  fontFamily: AppFonts.urbanist,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // White Content Area
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),

                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),

                child: Column(
                  children: [
                    // Circular Clock (smaller size)
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          _updateTime(details.localPosition);
                        },
                        onTapDown: (details) {
                          _updateTime(details.localPosition);
                        },
                        child: CustomPaint(
                          painter: ClockPainter(
                            isSelectingHour: isSelectingHour,
                            selectedHour: selectedHour,
                            selectedMinute: selectedMinute,
                            primaryColor: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              letterSpacing: 0.5,
                              fontFamily: AppFonts.urbanist,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        TextButton(
                          onPressed: () {
                            int finalHour = selectedHour == 12
                                ? 0
                                : selectedHour;
                            if (isPM && finalHour != 12) finalHour += 12;
                            if (!isPM && selectedHour == 12) finalHour = 0;

                            final selectedTime = TimeOfDay(
                              hour: finalHour,
                              minute: selectedMinute,
                            );
                            Navigator.of(context).pop(selectedTime);
                          },
                          child: Text(
                            'OK',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              letterSpacing: 0.5,
                              fontFamily: AppFonts.urbanist,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateTime(Offset position) {
    final center = const Offset(100, 100);
    final angle = math.atan2(position.dy - center.dy, position.dx - center.dx);
    final degrees = (angle * 180 / math.pi + 90) % 360;

    setState(() {
      if (isSelectingHour) {
        final hour = ((degrees / 30).round() % 12);
        selectedHour = hour == 0 ? 12 : hour;
      } else {
        final minute = ((degrees / 6).round() % 60);
        selectedMinute = (minute ~/ 5) * 5;
      }
    });
  }
}

///  Custom Clock Painter with Hour/Minute Toggle
class ClockPainter extends CustomPainter {
  final bool isSelectingHour;
  final int selectedHour;
  final int selectedMinute;
  final Color primaryColor;

  ClockPainter({
    required this.isSelectingHour,
    required this.selectedHour,
    required this.selectedMinute,
    required this.primaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background circle
    final bgPaint = Paint()
      ..color = Colors.grey.shade100
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, bgPaint);

    if (isSelectingHour) {
      // Draw hours: 1-12
      for (int i = 1; i <= 12; i++) {
        final angle = (i * 30 - 90) * math.pi / 180;
        final x = center.dx + (radius - 30) * math.cos(angle);
        final y = center.dy + (radius - 30) * math.sin(angle);

        final paragraphBuilder =
        ui.ParagraphBuilder(
          ui.ParagraphStyle(
            textAlign: TextAlign.center,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        )
          ..pushStyle(
            ui.TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          )
          ..addText(i.toString());

        final paragraph = paragraphBuilder.build()
          ..layout(const ui.ParagraphConstraints(width: 40));

        canvas.drawParagraph(paragraph, Offset(x - 20, y - 10));
      }

      // Draw hour indicator
      final selectedAngle = (selectedHour * 30 - 90) * math.pi / 180;
      final lineEnd = Offset(
        center.dx + (radius - 35) * math.cos(selectedAngle),
        center.dy + (radius - 35) * math.sin(selectedAngle),
      );

      final linePaint = Paint()
        ..color = primaryColor
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(center, lineEnd, linePaint);

      final centerCirclePaint = Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, 5, centerCirclePaint);

      final outerCirclePaint = Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(lineEnd, 16, outerCirclePaint);
    } else {
      // Draw minutes: 00, 05, 10, 15, ..., 55
      for (int i = 0; i < 12; i++) {
        final minute = i * 5;
        final angle = (i * 30 - 90) * math.pi / 180;
        final x = center.dx + (radius - 30) * math.cos(angle);
        final y = center.dy + (radius - 30) * math.sin(angle);

        final paragraphBuilder =
        ui.ParagraphBuilder(
          ui.ParagraphStyle(
            textAlign: TextAlign.center,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        )
          ..pushStyle(
            ui.TextStyle(
              color: Colors.grey.shade700,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          )
          ..addText(minute.toString().padLeft(2, '0'));

        final paragraph = paragraphBuilder.build()
          ..layout(const ui.ParagraphConstraints(width: 40));

        canvas.drawParagraph(paragraph, Offset(x - 20, y - 10));
      }

      // Draw minute indicator
      final selectedAngle = (selectedMinute * 6 - 90) * math.pi / 180;
      final lineEnd = Offset(
        center.dx + (radius - 35) * math.cos(selectedAngle),
        center.dy + (radius - 35) * math.sin(selectedAngle),
      );

      final linePaint = Paint()
        ..color = primaryColor
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(center, lineEnd, linePaint);

      final centerCirclePaint = Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, 5, centerCirclePaint);

      final outerCirclePaint = Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(lineEnd, 16, outerCirclePaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

