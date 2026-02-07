import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/model/applicant_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_utils/api_constants/api_constants.dart';
import 'package:flutter/material.dart';

import '../../../../app_widgets/app_custom_premiumPlan_dailog_widget/app_custom_premiumPlan_widget.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';

class ApplicantInformationController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  var isLoading = false.obs;

  var allList = <ApplicantModel>[].obs;
  var demoList = <ApplicantModel>[].obs;
  var interviewList = <ApplicantModel>[].obs;
  var selectedList = <ApplicantModel>[].obs;
  var notSelectedList = <ApplicantModel>[].obs;

  int jobId = 0;
  var selectedTab = 0.obs;

  /// -------- PLAN DETAILS -------- ///
  var activePlan = "".obs;
  var remainingViews = "".obs;
  var planLimit = "".obs;
  var limitWarningMessage = "".obs;
  var activePlanidfillter = "".obs;

  // Tab persistence key
  static const String selectedTabKey = 'selectedTab';

  var filteredList = <ApplicantModel>[].obs;


  final ScrollController scrollController = ScrollController();

  final int limit = 10;
  int offset = 0;

  var isMoreLoading = false.obs;
  var hasMoreData = true.obs;


  int? activePlanId;


  @override
  void onInit() {
    super.onInit();
    _initializeFromArguments(
    );
    scrollController.addListener(_scrollListener);
    searchController.addListener(() {
      applySearchFilter();
    });


    @override
  void onClose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }

}

  void _scrollListener() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 100) {

      if (!isMoreLoading.value && hasMoreData.value) {
        _loadMoreData();
      }
    }
  }
  void _loadMoreData() {
    offset += limit;
    fetchByStage(
      _getStageFromTab(),
      isLoadMore: true,
    );
  }
  String _getStageFromTab() {
    switch (selectedTab.value) {
      case 0:
        return "all";
      case 1:
        return "demo request";
      case 2:
        return "interview";
      case 3:
        return "selected";
      case 4:
        return "not selected";
      default:
        return "all";
    }
  }



  void applySearchFilter() {
    final query = searchController.text.trim().toLowerCase();

    // If empty → return original list
    if (query.isEmpty) {
      filteredList.assignAll(getCurrentList());
      return;
    }

    final list = getCurrentList();

    final result = list.where((item) {
      final name = item.profile?.profile?.name?.toLowerCase() ?? "";
      final city = item.profile?.address?.city?.toLowerCase() ?? "";
      return name.contains(query) || city.contains(query);
    }).toList();

    filteredList.assignAll(result);
  }


  void _initializeFromArguments() {
    final args = Get.arguments ?? {};
    jobId = args["jobId"] ?? 0;
    activePlanId = args["planId"];
    print("📦 RECEIVED PLAN ID (ApplicantInfo): $activePlanId");

    // Get tab from arguments or persisted state

    final incomingPlan = args["planName"] ?? "";

    if (incomingPlan.toString().isNotEmpty) {
      activePlan.value = incomingPlan.toString();
    }

    final incomingTab = args["selectedTab"] ??
        Get.parameters['tab'] ??
        _getPersistedTab();

    debugPrint("🟢 All applicate  Page Opened");
    debugPrint("📦 PLAN NAME Active Plan: ${activePlan.value}");


    selectedTab.value = int.tryParse(incomingTab.toString()) ?? 0;

    print("📌 Initialized with selectedTab = ${selectedTab.value}, jobId = $jobId");

    // Load data for current tab
    _loadCurrentTabData();
  }

  int _getPersistedTab() {
    // You can use GetStorage or other persistence method here
    // For now, using a simple approach
    return 0;
  }

  void _persistTab(int tab) {
    // Persist tab state if needed
  }


  // void changeTab(int index) {
  //
  // }

  void clearCurrentList() {
    getCurrentList().clear();
  }

  void changeTab(int index) {

    selectedTab.value = index;

    offset = 0;
    hasMoreData.value = true;

    clearCurrentList();
    fetchByStage(_getStageFromTab());

    print("🔄 changeTab called → $index");

    if (selectedTab.value == index) {
      print("🔄 Same tab clicked, refreshing data");
      _loadCurrentTabData();
      return;
    }

    selectedTab.value = index;
    _persistTab(index);
    _loadCurrentTabData();
  }

  void _loadCurrentTabData() {
    switch (selectedTab.value) {
      case 0:
        fetchByStage("all");
        break;
      case 1:
        fetchByStage("demo request");
        break;
      case 2:
        fetchByStage("interview");
        break;
      case 3:
        fetchByStage("selected");
        break;
      case 4:
        fetchByStage("not selected");
        break;
    }


    Future.delayed(Duration(milliseconds: 100), () {
      applySearchFilter();
    });

  }

  // Public method to refresh current tab data
  void refreshCurrentTab() {
    print("🔄 Refreshing current tab: ${selectedTab.value}");
    _loadCurrentTabData();
  }

  // Method to change tab and refresh
  void changeTabWithRefresh(int index) {
    selectedTab.value = index;
    _persistTab(index);
    _loadCurrentTabData();
  }

  Future<void> fetchByStage(
      String stage, {
        bool isLoadMore = false,
      }) async {

    if (!isLoadMore) {
      isLoading.value = true;
      offset = 0;
    } else {
      isMoreLoading.value = true;
    }

    final endpoint =
        "${ApiConstants.jobFilterStagesApplications}/$jobId"
        "?stage=${Uri.encodeComponent(stage)}"
        "&limit=$limit"
        "&offset=$offset";

    await apiService.performGetRequest(
      endPoint: endpoint,

      successFromJson: (json) {


        // ✅ SET PLAN DETAILS (VERY IMPORTANT)
        if (json["plan_id"] != null) {
          activePlanId = int.tryParse(json["plan_id"].toString());
          debugPrint("✅ Active Plan ID set = $activePlanId");
        }

        if (json["activePlan"] != null) {
          activePlan.value = json["activePlan"].toString();
        }


        if (json["remaining_views"] != null) {
          remainingViews.value = json["remaining_views"].toString();
        }

        if (json["plan_limit"] != null) {
          planLimit.value = json["plan_limit"].toString();
        }

        if (json["limitMessage"] != null) {
          limitWarningMessage.value =
              json["limitMessage"]["plan_message"]?.toString() ?? "";
        }

        print("🟢 PLAN: ${activePlan.value}");
        print("🟢 REMAINING: ${remainingViews.value}");
        print("📦 ACTIVE PLAN ID (Applicants): ${activePlanidfillter.value}");



        List data = json["data"] ?? [];
        List<ApplicantModel> parsed =
        data.map((e) => ApplicantModel.fromJson(e)).toList();

        if (parsed.length < limit) {
          hasMoreData.value = false;
        }

        final list = getCurrentList();

        if (isLoadMore) {
          list.addAll(parsed);
        } else {
          list.assignAll(parsed);
        }

        applySearchFilter();

        isLoading.value = false;
        isMoreLoading.value = false;
        return true;
      },

      errorFromJson: (_) {
        isLoading.value = false;
        isMoreLoading.value = false;
        return false;
      },
    );
  }


  // bool canViewApplicant(ApplicantModel applicant) {
  //   final plan = activePlan.value.toLowerCase();
  //   final viewsLeft = int.tryParse(remainingViews.value) ?? 0;
  //
  //   // Already viewed, allow always
  //   if (applicant.profile?.profile?.isViewed == true) return true;
  //
  //   if (plan == "enterprise") return true;
  //
  //   if ((plan == "pro" || plan == "free") && viewsLeft > 0) return true;
  //
  //   return false; // limit reached
  // }


  // bool canViewApplicant(ApplicantModel applicant) {
  //
  //   if (applicant.profile?.profile?.isViewed == true) return true;
  //   final remaining = int.tryParse(remainingViews.value) ?? 0;
  //   // final remaining = 0;
  //   return remaining > 0;
  // }

  bool canViewApplicant(ApplicantModel applicant) {
    if (applicant.profile?.profile?.isViewed == true) return true;

    if (activePlanId == null) return false;

    final adminPlansCtrl = Get.find<adminSubscriptionPlansController>();
    final plan = adminPlansCtrl.getPlanById(activePlanId!);

    if (plan == null) return false;

    final limit = plan.limits.applicantViews;

    // Enterprise
    if (limit == null) return true;

    final remaining = int.tryParse(remainingViews.value) ?? 0;
    return remaining > 0;
  }




  // bool canUseAI() {
  //   // ❌ If planId not received
  //   if (activePlanId == null) return false;
  //
  //   final adminPlansCtrl =
  //   Get.find<adminSubscriptionPlansController>();
  //
  //   final plan = adminPlansCtrl.getPlanById(activePlanId!);
  //
  //   // ❌ Plan not found in admin config
  //   if (plan == null) return false;
  //
  //   // 🔑 AI LIMIT LOGIC
  //   final aiLimit = plan.limits.aiLimit;
  //
  //   // ✅ Unlimited (Enterprise)
  //   if (aiLimit == null) return true;
  //
  //   // ✅ Limited (Pro)
  //   return aiLimit > 0;
  //
  //   // ❌ Free (aiLimit = 0)
  // }


  bool canUseAI() {
    debugPrint("🤖 canUseAI() called");

    // 1️⃣ PlanId check
    if (activePlanId == null) {
      debugPrint("❌ activePlanId is NULL");
      return false;
    }

    debugPrint("✅ activePlanId = $activePlanId");

    // 2️⃣ Get admin plan controller
    final adminPlansCtrl =
    Get.find<adminSubscriptionPlansController>();

    debugPrint("📦 adminSubscriptionPlansController instance found");

    // 3️⃣ Fetch plan by id
    final plan = adminPlansCtrl.getPlanById(activePlanId!);

    if (plan == null) {
      debugPrint("❌ No admin plan found for id = $activePlanId");
      return false;
    }

    debugPrint("✅ Plan found → ${plan.name}");
    debugPrint("📊 Plan limits → ${plan.limits}");

    // 4️⃣ AI limit logic
    final aiLimit = plan.limits.aiLimit;

    debugPrint("🔢 AI Limit = $aiLimit");

    // 5️⃣ Unlimited (Enterprise)
    if (aiLimit == null) {
      debugPrint("🚀 AI UNLIMITED (Enterprise plan)");
      return true;
    }

    // 6️⃣ Limited (Pro)
    if (aiLimit > 0) {
      debugPrint("🟢 AI ALLOWED (Remaining limit = $aiLimit)");
      return true;
    }

    // 7️⃣ Free
    debugPrint("⛔ AI NOT ALLOWED (Free plan or limit exhausted)");
    return false;
  }




  // bool canUseAI() {
  //   final plan = activePlan.value.toLowerCase();
  //
  //   // If API not loaded yet or empty → treat as FREE
  //   if (plan.isEmpty) return false;
  //
  //   // Only Pro & Enterprise allowed
  //   return plan == "pro" || plan == "enterprise";
  // }


  List<ApplicantModel> getCurrentList() {
    switch (selectedTab.value) {
      case 0:
        return allList;
      case 1:
        return demoList;
      case 2:
        return interviewList;
      case 3:
        return selectedList;
      case 4:
        return notSelectedList;
      default:
        return allList;
    }
  }



  Future<void> checkApplicantViewCount(int jobId, int profileId) async {
    print("📌 Checking applicant view count");
    print("👉 jobId: $jobId");
    print("👉 profileId: $profileId");

    final String url = "${ApiConstants.baseUrl}/api/recruiter/view-applicant-count/$jobId/$profileId";
    print("🌍 FULL URL: $url");

    final bearerToken = await sharedPreferencesHelper.getAccessToken();
    print("🌍 Token: $bearerToken");

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $bearerToken",// replace with your token
        },
        body: jsonEncode({}), // empty body as Postman shows
      );

      print("📥 RESPONSE STATUS: ${response.statusCode}");
      print("📥 RESPONSE BODY:");

      // Try parsing JSON
      try {
        final data = json.decode(response.body);
        print(const JsonEncoder.withIndent('  ').convert(data));
      } catch (e) {
        print(response.body); // fallback
      }

    } catch (e) {
      print("❌ Error calling API:");
      print(e);
    }
  }



}