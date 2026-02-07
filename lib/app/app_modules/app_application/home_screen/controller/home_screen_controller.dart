import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart' hide apiService;
import 'package:get/get.dart';
import '../../../../app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/firebase/crashlytics_service.dart';
import '../../../../app_repositories/firebase/firebase_service.dart';
import '../../../../app_repositories/model/home_screen_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart' hide apiService;
import '../../../../app_utils/api_constants/api_constants.dart';
import '../../../../app_widgets/app_custom_subscription_widget/app_custom_free_subscription_widget.dart';
import '../../../../app_widgets/app_custom_terms_conditions_popup/app_custom_terms_conditions_popup.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import '../../admin_subscription_plan/admin_subscription_plan_model.dart';
import '../../subscription/subscription_plans/controller/subscription_plans_controller.dart';

class HomeScreenController extends GetxController {
  var searchTextController = TextEditingController();
  var searchFocusNode = FocusNode();

  var carList = [
    {'number': "-", 'values': "Open Job \nPost"},
    {'number': "-", 'values': "Total \nApplicants"},
    {'number': "-", 'values': "Under \nReview"},
    {'number': "-", 'values': "Demo \nRequest "},
    {'number': "-", 'values': "Selected \nInterview"},
    {'number': "-", 'values': "Selected \nCandidates"},
  ];

  RxString Schoolnamepayment = "".obs;
  RxString email = "".obs;
  RxString phone = "".obs;



  // ✅ New variables to store API data
  String schoolName = '';
  String schoolAddress = '';
  // String recruiterPlan = '';

  int? recruiterPlanId;
  AdminSubscriptionPlan? recruiterPlan;



  late adminSubscriptionPlansController adminPlansController;

  void assignRecruiterPlan(int planId) {
    recruiterPlan = adminPlansController.getPlanById(planId);

    update();
  }





  bool isLoading = false;
  String errorMessage = '';

  // Observable for notification badge
  var hasNewNotifications = false.obs;

// Optional: number of unread notifications
  var unreadNotificationCount = 0.obs;

  Summary? summary;
  List<JobPost> jobPosts = [];

  bool isInitialLoading = true;

  //pagination
  int limit = 3;
  int offset = 0;

  bool hasMoreData = true;
  bool isPaginationLoading = false;
  late ScrollController scrollController;



  @override
  void onInit() {
    super.onInit();
    CrashlyticsService.setScreen('HomeScreen');
    CrashlyticsService.log('HomeScreen initialized');

    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);

    adminPlansController =
        Get.put(adminSubscriptionPlansController(), permanent: true);

    _initData();
  }


  Future<void> _initData() async {
    await adminPlansController.fetchAdminPlans(); // 🔥 FIRST
    await fetchSchoolDetails();                   // 🔥 THEN

    fetchNotifications();
    loadAllData();

    // ✅ Process pending notification after data is ready
    // This handles app launch from terminated state via notification tap
    if (FirebaseService.hasPendingNotification()) {
      debugPrint("🚀 HomeScreen ready - processing pending notification");
      // Small delay to ensure navigation context is ready
      Future.delayed(const Duration(milliseconds: 300), () {
        FirebaseService.processPendingNotification();
      });
    } else {
      // Only show popups if NOT navigating from notification
      Future.delayed(const Duration(milliseconds: 500), () {
        checkAndShowProfilePopup();
      });
    }
  }

  // @override
  // void onInit() {
  //   super.onInit();
  //   scrollController = ScrollController();
  //   scrollController.addListener(_scrollListener);
  //
  //
  //   adminPlansController = Get.put(adminSubscriptionPlansController(), permanent: true,);
  //
  //   adminPlansController.fetchAdminPlans();
  //
  //   fetchNotifications();
  //   loadAllData();
  //
  //   Future.delayed(Duration(milliseconds: 500), () {
  //     checkAndShowProfilePopup();
  //   });
  //
  // }


  Future<void> refreshHomeScreen() async {
    offset = 0;
    jobPosts.clear();
    hasMoreData = true;

    await fetchSchoolDetails();
    await fetchHomeScreenData();
    await fetchNotifications();
  }
  void _scrollListener() {
    if (!scrollController.hasClients) return;

    // Trigger when near the bottom
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {

      if (!isPaginationLoading && hasMoreData) {
        print("⬇️ Near bottom → load more data");

        fetchHomeScreenData(isLoadMore: true); // directly fetch next batch
      }
    }
  }

  /// Onboarding Flow: T&C Acceptance -> Free Plan Popup
  /// This method handles the sequential popup flow for new users
  Future<void> checkAndShowProfilePopup() async {
    // Step 1: Check if terms are accepted
    bool isTermsAccepted = await sharedPreferencesHelper.getIsTermsAccepted();

    if (!isTermsAccepted) {
      // Show Terms & Conditions popup first
      await Get.dialog(
        AppCustomTermsConditionsPopup(
          onAccepted: () {
            // After T&C accepted, show Free Plan popup
            _showFreePlanPopup();
          },
        ),
        barrierDismissible: false, // User must accept or close via X button
      );
      return;
    }

    // Step 2: If terms already accepted, check if Free Plan popup should show
    bool shouldShowFreePlan = await sharedPreferencesHelper.getShowProfileSuccessPopup();

    if (shouldShowFreePlan) {
      await _showFreePlanPopup();
    }
  }

  /// Shows the Free Plan introduction popup
  Future<void> _showFreePlanPopup() async {
    await Get.put(SubscriptionController());
    await Get.dialog(
      AppCustomFreeSubscriptionWidget(),
      barrierDismissible: true,
    );

    // After showing once, disable it permanently
    await sharedPreferencesHelper.setShowProfileSuccessPopup(false);
  }

  // void updatePlan(String planName) {
  //   recruiterPlan = planName;
  //   update(); // refresh UI
  // }



  Future<void> loadAllData() async {
    isInitialLoading = true;
    update();

    await fetchSchoolDetails();
    await fetchHomeScreenData();

    isInitialLoading = false;
    update();
  }

  Future<void> fetchSchoolDetails() async {
    try {
      isLoading = true;
      update(); // notify UI

      final response = await apiService.performGetRequest(
        endPoint: ApiConstants.SchoolDetailsEndpoint,
        successFromJson: (data) {
          if (data['data'] != null && data['data'].isNotEmpty) {
            final school = data['data'][0];
            schoolName = school['school_name'] ?? '';
            schoolAddress = school['school_address'] ?? '';
            recruiterPlanId = school['recruiter_plan_id'];

            if (recruiterPlanId != null) {
              assignRecruiterPlan(recruiterPlanId!);
            }

            if (recruiterPlanId != null) {
              adminPlansController.setCurrentPlanId(recruiterPlanId!);
            }

            print("🏫 School Name: $schoolName");
            print("📍 Address: $schoolAddress");
            print("💳 Plan ID: $recruiterPlanId");
            print("💳 Plan Name: ${recruiterPlan?.name}");

          }
          return data;
        },
        errorFromJson: (error) {
          print("❌ Error fetching school details: ${error['message']}");
          return error;
        },
      );
    } catch (e, stack) {
      print("⚠️ Exception: $e");
      CrashlyticsService.recordError(e, stack, reason: 'Error fetching school details');
    } finally {
      isLoading = false;
      update();
    }
  }
  void updateCarList() {
    carList = [
      {'number': "${summary?.openJobPost ?? 0}", 'values': "Open Job \nPost"},
      {'number': "${summary?.totalApplications ?? 0}", 'values': "Total \nApplicants"},
      {'number': "${summary?.underReview ?? 0}", 'values': "Under \nReview"},
      {'number': "${summary?.demoRequest ?? 0}", 'values': "Demo \nRequest"},
      {'number': "${summary?.selectedForInterview ?? 0}", 'values': "Selected \nInterview"},
      {'number': "${summary?.selectedCandidates ?? 0}", 'values': "Selected \nCandidates"},
    ];
    update(); // <-- triggers UI rebuild
  }



  Future<void> fetchHomeScreenData({bool isLoadMore = false}) async {
    // 🛑 Stop if no more data
    if (isLoadMore && !hasMoreData) return;

    try {
      if (!isLoadMore) {
        // 🔹 Initial load / pull to refresh
        isInitialLoading = true;
        errorMessage = '';
        offset = 0;
        hasMoreData = true;
        jobPosts.clear();
        update();
      } else {
        // 🔹 Pagination load
        isPaginationLoading = true;
        update();
      }

      print("➡️ API CALL → limit=$limit offset=$offset");

      final response =
      await apiService.performGetRequest<Map<String, dynamic>>(
        endPoint:
        '${ApiConstants.HomeScreenEndpoint}?limit=$limit&offset=$offset',
        successFromJson: (data) {
          if (data['status'] == "Success" && data['data'] != null) {
            final homeData = HomeScreenResponse.fromJson(data['data']);
            summary = homeData.summary;

            final List<JobPost> apiJobs = homeData.jobPosts ?? [];

            print("📦 API returned ${apiJobs.length} items");

            // 🔹 Remove duplicates using jobPostId
            final List<JobPost> uniqueJobs = apiJobs.where((newJob) {
              return !jobPosts.any(
                    (existingJob) =>
                existingJob.jobPostId == newJob.jobPostId,
              );
            }).toList();

            // 🔹 Add only unique jobs
            jobPosts.addAll(uniqueJobs);

            // 🔹 Update offset ONLY by added items
         //   offset += uniqueJobs.length;
            offset = jobPosts.length;


            // 🔹 Stop pagination correctly
         //   hasMoreData = apiJobs.length == limit;
            hasMoreData = uniqueJobs.length == limit;


            // 🔹 Update summary cards
            updateCarList();

            if (jobPosts.isEmpty) {
              errorMessage = 'no_data';
            }

            print("✅ Unique added: ${uniqueJobs.length}");
            print("🧾 Total loaded: ${jobPosts.length}");
            print("📍 New offset: $offset");
            print("🔚 hasMoreData: $hasMoreData");
          } else {
            errorMessage = 'server_issue';
          }
          return data;
        },
        errorFromJson: (error) {
          print("❌ API Error: ${error['message']}");
          errorMessage = 'server_issue';
          return error;
        },
      );
    } catch (e, stack) {
      print("⚠️ Exception: $e");
      CrashlyticsService.recordError(e, stack, reason: 'Error fetching home screen data');
      errorMessage = 'server_issue';
    } finally {
      isInitialLoading = false;
      isPaginationLoading = false;
      update();
    }
  }






  // Future<void> fetchHomeScreenData() async {
  //   try {
  //     isLoading = true;
  //     errorMessage = '';
  //     update();
  //
  //     final response = await apiService.performGetRequest<Map<String, dynamic>>(
  //       endPoint: ApiConstants.HomeScreenEndpoint,
  //       successFromJson: (data) {
  //         if (data['status'] == "Success" && data['data'] != null) {
  //           final homeData = HomeScreenResponse.fromJson(data['data']);
  //           summary = homeData.summary;
  //           jobPosts = homeData.jobPosts;
  //           updateCarList(); // <-- make sure GridView updates
  //
  //           if (jobPosts.isEmpty) {
  //             errorMessage = 'no_data';
  //           }
  //
  //
  //
  //           // ✅ Dynamic card updates
  //           // carList = [
  //           //   {'number': "${summary?.openJobPost ?? 0}", 'values': "Open Job \nPost"},
  //           //   {'number': "${summary?.totalApplications ?? 0}", 'values': "Total \nApplicants"},
  //           //   {'number': "${summary?.underReview ?? 0}", 'values': "Under \nReview"},
  //           //   {'number': "${summary?.demoRequest ?? 0}", 'values': "Demo \nRequest"},
  //           //   {'number': "${summary?.selectedForInterview ?? 0}", 'values': "Selected \nInterview"},
  //           //   {'number': "${summary?.selectedCandidates ?? 0}", 'values': "Selected \nCandidates"},
  //           // ];
  //
  //           print("✅ Home Screen Summary Loaded!");
  //         } else {
  //           errorMessage = 'server_issue';
  //         }
  //         return data;
  //       },
  //       errorFromJson: (error) {
  //         print("❌ Error: ${error['message']}");
  //         errorMessage = 'server_issue';
  //         return error;
  //       },
  //     );
  //   } catch (e) {
  //     print("⚠️ Exception: $e");
  //     errorMessage = 'server_issue';
  //   } finally {
  //     isLoading = false;
  //     update();
  //   }
  // }

  // Fetch unread notifications from API
  Future<void> fetchNotifications() async {
    try {
      // Example API call using your apiService
      final response = await apiService.performGetRequest(
        endPoint: "/api/recruiter-notification",
        successFromJson: (data) {
          if (data['status'] == "Success" && data['notifications'] != null) {
            final notifications = data['notifications'] as List<dynamic>;

            // Count unread notifications
            unreadNotificationCount.value =
                notifications.where((n) => n['is_read'] == 0).length;

            // Show badge if there are unread notifications
            hasNewNotifications.value = unreadNotificationCount.value > 0;
          }
          return data;
        },
        errorFromJson: (error) {
          print("❌ Notification fetch error: ${error['message']}");
          return error;
        },
      );
    } catch (e, stack) {
      print("⚠️ Exception fetching notifications: $e");
      CrashlyticsService.recordError(e, stack, reason: 'Error fetching notifications');
      hasNewNotifications.value = false;
    }
  }

// Mark notifications as read
//   void markNotificationsAsRead() {
//     hasNewNotifications.value = false;
//     unreadNotificationCount.value = 0;
//
//     // Call API to mark all as read
//     apiService.performPostRequest(
//       endPoint: ApiConstants.MarkNotificationReadEndpoint,
//       body: {},
//       successFromJson: (data) => data,
//       errorFromJson: (error) => error,
//     );
//   }




// @override
//   void onClose() {
//   scrollController.dispose();
//     searchTextController.dispose();
//     searchFocusNode.dispose();
//     super.onClose();
//   }



// In your HomeScreenController

  Future<void> testShowTermsPopup() async {
    await Get.dialog(
      AppCustomTermsConditionsPopup(
        onAccepted: () {
          print("✅ Terms accepted in test mode");
          _showFreePlanPopup();
        },
      ),
      barrierDismissible: false,
    );
  }



}
