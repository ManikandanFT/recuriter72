import 'dart:convert';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../app_repositories/model/StageResponse.dart';
import '../../../../app_repositories/model/applicant_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_routes/app_routes/app_routes.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import 'applicant_information_controller.dart';

class AllApplicantsDetailController extends GetxController {
  static bool isFromApplyJobs = false;


  static void apply() {
    print("Apply button clicked");
  }

  final isWorkExpanded = false.obs;
  final isLoading = false.obs;
  RxList<bool> workExpandStates = <bool>[].obs;

  late ApplicantModel candidate;
  int jobId = 0;
  int sourceTab = 0;
  var activePlan = "".obs;

  int? activePlanId;
  final canViewContactInfo = false.obs;

  // Track if navigation is from notification
  bool isFromNotification = false;
  // Track the resolved current stage from notification
  String currentStage = 'all';

  @override
  void onInit() {
    super.onInit();
    _initializeFromArguments();
  }

  void _initializeFromArguments() {
    final args = Get.arguments;
    candidate = args['candidate'];
    jobId = args['jobId'] ?? 0;
    sourceTab = args['sourceTab'] ?? 0;

    // Check if navigation is from notification
    isFromNotification = args['fromNotification'] ?? false;
    currentStage = args['currentStage'] ?? 'all';

    final workExperienceList = candidate.profile?.workExperience ?? [];
    workExpandStates.value = List.filled(workExperienceList.length, false);

    print("✅ Detail Controller - Job ID: $jobId, Source Tab: $sourceTab");
    print("✅ Candidate applicationId: ${candidate.applicationId}");
    print("✅ Active Plan: ${activePlan.value}");
    print("✅ From Notification: $isFromNotification");
    print("✅ Current Stage: $currentStage");
    print("✅ Candidate Current Status: ${candidate.currentStatus}");

    activePlanId = args['planId'];
    print("📌 Received Plan ID: $activePlanId");

    // Resolve contact permission (async to ensure plans are loaded)
    _resolveContactPermission();
  }


  // Future<void> fetchAdminPlans() async {
  //   if (isLoaded) return;
  //
  //   await apiService.performGetRequest(
  //     endPoint: "/api/admin-subscription-information",
  //     successFromJson: (data) {
  //       final List list = data['data'];
  //
  //       for (var item in list) {
  //         final plan = AdminSubscriptionPlan.fromJson(item);
  //         plansById[plan.id] = plan;
  //       }
  //
  //       isLoaded = true;
  //       update();
  //       return data;
  //     },
  //     errorFromJson: (e) => e,
  //   );
  // }

  Future<void> _resolveContactPermission() async {
    if (activePlanId == null) {
      print("⚠️ activePlanId is null, hiding contact info");
      canViewContactInfo.value = false;
      return;
    }

    try {
      // Ensure adminSubscriptionPlansController is registered
      if (!Get.isRegistered<adminSubscriptionPlansController>()) {
        print("⚠️ adminSubscriptionPlansController not registered");
        canViewContactInfo.value = false;
        return;
      }

      final adminCtrl = Get.find<adminSubscriptionPlansController>();

      // Ensure admin plans are loaded
      if (!adminCtrl.isLoaded) {
        print("📌 Admin plans not loaded, fetching...");
        await adminCtrl.fetchAdminPlans();
      }

      final plan = adminCtrl.getPlanById(activePlanId!);

      if (plan == null) {
        print("⚠️ Plan not found for ID: $activePlanId");
        canViewContactInfo.value = false;
        return;
      }

      canViewContactInfo.value = plan.limits.showContactDetails;
      print("🔐 canViewContactInfo = ${canViewContactInfo.value}");
      print("📌 Plan Name: ${plan.name}");
    } catch (e) {
      print("❌ Error resolving contact permission: $e");
      canViewContactInfo.value = false;
    }
  }


  String calculateDuration(WorkExperience exp) {
    int _getMonthNumber(String? month) {
      // Handle null or empty month strings
      if (month == null || month.isEmpty) {
        return 1; // Default to January
      }
      try {
        return DateFormat('MMMM').parse(month).month;
      } catch (e) {
        // Fallback if parsing fails
        return 1;
      }
    }

    final start = DateTime(
      exp.fromYear ?? 0,
      _getMonthNumber(exp.fromMonth),
    );

    final end = exp.isPresent == 1
        ? DateTime.now()
        : DateTime(
      exp.toYear ?? 0,
      _getMonthNumber(exp.toMonth),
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

  int _monthNumber(String? month) {
    if (month == null) return 1;
    const map = {
      "Jan": 1, "Feb": 2, "Mar": 3, "Apr": 4,
      "May": 5, "Jun": 6, "Jul": 7, "Aug": 8,
      "Sep": 9, "Oct": 10, "Nov": 11, "Dec": 12,
    };
    return map[month] ?? 1;
  }

  Future<void> _handleApiResponse(bool success, int targetTab) async {
    if (success) {
      // Check if coming from notification
      if (isFromNotification) {
        // Coming from notification - navigate to home screen
        // print("📌 Coming from notification, navigating to home");
        // Get.offAllNamed(AppRoutes.homeScreen);

        Get.offNamed(
          AppRoutes.applicationinformation,
          arguments: {
            'jobId': jobId,
            'selectedTab': 1,
            'planId': activePlanId,
          },
        );
      } else {
        // Normal flow - navigate back to applicant information with correct tab
        Get.until((route) => route.settings.name == AppRoutes.applicationinformation);
        //
        // Get.offNamed(
        //   AppRoutes.applicationinformation,
        //   arguments: {
        //     'jobId': jobId,
        //     'selectedTab': 1,
        //     'planId': activePlanId,
        //   },
        // );

        // Refresh the data and set correct tab
        if (Get.isRegistered<ApplicantInformationController>()) {
          final applicantController = Get.find<ApplicantInformationController>();
          applicantController.changeTabWithRefresh(targetTab);
        }
      }
    }
  }

  Future<void> notseletedrequestDemo() async {
    if (candidate.applicationId == null) return;

    isLoading.value = true;
    try {
      final response = await apiService.performPostRequest<StageResponse>(
        endpoint: '/api/recruiter/application/${candidate.applicationId}/stage',
        requestBody: {
          "stage": "Not Selected",
          "details": {
            "previousStage": "Demo Request",
            "message": "Your demo was not selected"
          }
        },
        successFromJson: (json) => StageResponse.fromJson(json),
        errorFromJson: (json) => StageResponse.fromError(json),
      );

      if (response.success) {
        // Get.snackbar('Success', response.message);
        await _handleApiResponse(true, 4); // Not Selected tab
      } else {
        print("❌ notseletedrequestDemo Error: ${response.message}");
        // Get.snackbar('Error', response.message);
      }
    } catch (e, stack) {
      print("❌ notseletedrequestDemo Exception: $e");
      print(stack);
      // Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> requestDemo() async {
    if (candidate.applicationId == null) return;

    isLoading.value = true;
    try {
      final response = await apiService.performPostRequest<StageResponse>(
        endpoint: '/api/recruiter/application/${candidate.applicationId}/stage',
        requestBody: {
          "stage": "Demo Request",
          "details": {"message": "Please upload demo video"}
        },
        successFromJson: (json) => StageResponse.fromJson(json),
        errorFromJson: (json) => StageResponse.fromError(json),
      );

      if (response.success) {
        // Get.snackbar('Success', response.message);
        await _handleApiResponse(true, 1); // Demo Video tab
      } else {
        print("❌ RequestDemo Error: ${response.message}");
        // Get.snackbar('Error', response.message);
      }
    } catch (e, stack) {
      print("❌ RequestDemo Exception: $e");
      print(stack);
      // Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // bool canShowContactInfo() {
  //   return canViewContactInfo.value;
  // }

  bool canShowContactInfo() {
    return canViewContactInfo.value;
  }

  /// Check if the applicant is in "Demo Request" stage
  bool isInDemoRequestStage() {
    final status = candidate.currentStatus.toLowerCase().trim();
    return status == 'demo request' ||
        status == 'demo_request' ||
        status == 'demo requested' ||
        currentStage == 'demo request';
  }

  /// Check if action buttons should be enabled
  /// Returns true if buttons should be enabled (applicant is NOT in demo request stage)
  bool canPerformActions() {
    // If in demo request stage, buttons should be disabled
    return !isInDemoRequestStage();
  }

  /// Check if "Not Selected" button should be enabled
  /// Disabled if applicant is in "demo request" stage (waiting for demo) or already "not selected"
  bool canMarkAsNotSelected() {
    final status = candidate.currentStatus.toLowerCase().trim();
    // Disable if in demo request stage (applicant is waiting to upload demo)
    // or if already marked as not selected
    return status != 'demo request' &&
        status != 'demo_request' &&
        status != 'demo requested' &&
        status != 'not selected' &&
        status != 'not_selected' &&
        status != 'rejected';
  }

  /// Check if "Request Demo" button should be enabled
  /// Disabled if applicant is already in demo request or later stages
  bool canRequestDemo() {
    final status = candidate.currentStatus.toLowerCase().trim();
    // Can request demo only if not already in demo request, interview, selected, or not selected
    return status != 'demo request' &&
        status != 'demo_request' &&
        status != 'demo requested' &&
        status != 'interview' &&
        status != 'interview scheduled' &&
        status != 'selected' &&
        status != 'not selected' &&
        status != 'not_selected' &&
        status != 'rejected';
  }

}