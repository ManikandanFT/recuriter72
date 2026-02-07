//
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/controller/profile_screen_controller.dart';
// import 'package:talent_force_recruiter/app/app_routes/app_routes/app_routes.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
// import 'package:talent_force_recruiter/app/app_repositories/model/manage_subscription_plan_model.dart';
//
//
// class ManageSubscriptionController extends GetxController {
//   RxList<ManageSubscriptionPlan> plans = <ManageSubscriptionPlan>[].obs;
//   RxBool isLoading = false.obs;
//
//   // For Pro / Enterprise toggle
//   RxString selectedPlan = "Pro".obs;
//
//   @override
//   void onInit() {
//     fetchPlans();
//     super.onInit();
//   }
//
//   void selectPlan(String planName) {
//     selectedPlan.value = planName;
//   }
//
//   ManageSubscriptionPlan? get currentPlan {
//     if (plans.isEmpty) return null;
//     return plans.firstWhereOrNull(
//           (p) => p.name.toLowerCase() == selectedPlan.value.toLowerCase(),
//     );
//   }
//   Future<void> fetchPlans() async {
//     try {
//       isLoading.value = true;
//
//       final response = await apiService.performGetRequest(
//         endPoint: "/api/recruiter-subscription-details",
//         successFromJson: (json) {
//           final data = json["data"];
//           return [ManageSubscriptionPlan.fromJson(data)];
//         },
//         errorFromJson: (json) {
//           return <ManageSubscriptionPlan>[];
//         },
//       );
//
//       plans.value = List<ManageSubscriptionPlan>.from(response);
//
//     } catch (e) {
//       print("❌ fetchPlans ERROR: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
// }

import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/manage_subscription_plan_model.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';

class ManageSubscriptionController extends GetxController {
  RxList<ManageSubscriptionPlan> plans = <ManageSubscriptionPlan>[].obs;
  RxBool isLoading = false.obs;

  // Selected plan (default to null, will be set after fetching plans)
  RxString selectedPlan = "".obs;

  @override
  void onInit() {
    fetchPlans();
    super.onInit();
  }

  void selectPlan(String planName) {
    selectedPlan.value = planName;
  }

  // Current active plan
  ManageSubscriptionPlan? get currentPlan {
    if (plans.isEmpty) return null;

    // 1️⃣ Try to find the plan matching selectedPlan first
    var plan = plans.firstWhereOrNull(
          (p) => p.name.toLowerCase() == selectedPlan.value.toLowerCase(),
    );

    // 2️⃣ If not found, return the first plan with statusBadge "Active"
    plan ??= plans.firstWhereOrNull((p) => p.statusBadge.toLowerCase() == "active");

    // 3️⃣ If still null, fallback to first plan in list
    plan ??= plans.first;

    return plan;
  }

  Future<void> fetchPlans() async {
    try {
      isLoading.value = true;

      final response = await apiService.performGetRequest(
        endPoint: ApiConstants.subscriptionDetails,
        successFromJson: (json) {
          final data = json["data"];
          return [ManageSubscriptionPlan.fromJson(data)];
        },
        errorFromJson: (json) {
          return <ManageSubscriptionPlan>[];
        },
      );

      plans.value = List<ManageSubscriptionPlan>.from(response);

      // ✅ Automatically select the active plan
      final activePlan = plans.firstWhereOrNull(
            (p) => p.statusBadge.toLowerCase() == "active",
      );

      if (activePlan != null) {
        selectedPlan.value = activePlan.name;
      } else if (plans.isNotEmpty) {
        selectedPlan.value = plans.first.name; // fallback
      }

    } catch (e) {
      print("❌ fetchPlans ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }
}








