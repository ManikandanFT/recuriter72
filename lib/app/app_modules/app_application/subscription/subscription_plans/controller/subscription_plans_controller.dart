//
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
// import 'package:talent_force_recruiter/app/app_repositories/model/subscription_plans_model.dart';
// import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';
//
//
// class SubscriptionController extends GetxController {
//   RxList<SubscriptionPlan> plans = <SubscriptionPlan>[].obs;
//   RxBool isLoading = false.obs;
//
//   // For Pro / Enterprise toggle
//   RxString selectedPlan = "Pro".obs;
//
//   RxBool isProLimited = false.obs;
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
//   SubscriptionPlan? get currentPlan {
//     if (plans.isEmpty) return null;
//     return plans.firstWhereOrNull(
//           (p) => p.name.toLowerCase() == selectedPlan.value.toLowerCase(),
//     );
//   }
//
//
//   Future<void> fetchPlans() async {
//     try {
//       isLoading.value = true;
//
//       final response = await apiService.performGetRequest(
//         endPoint: ApiConstants.subscriptionInformation,
//         successFromJson: (json) {
//           final List list = json["data"];
//           return list.map((e) => SubscriptionPlan.fromJson(e)).toList();
//         },
//         errorFromJson: (json) {
//           print("❌ Subscription API Error: $json");
//           return <SubscriptionPlan>[];
//         },
//       );
//
//       plans.value = List<SubscriptionPlan>.from(response);
//
//     } catch (e) {
//       print("❌ fetchPlans ERROR: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
//
//
//
//
//
//
//



// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_repositories/model/subscription_plans_model.dart';
// import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
// import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';
//
// class SubscriptionController extends GetxController {
//   RxList<SubscriptionPlan> plans = <SubscriptionPlan>[].obs;
//   RxBool isLoading = false.obs;
//
//   /// 🔥 Selected plan by ID (NOT name)
//   RxInt? selectedPlanId = RxInt(0);
//
//   @override
//   void onInit() {
//     fetchPlans();
//     super.onInit();
//   }
//
//   /// Select plan by ID
//   void selectPlanById(int id) {
//     selectedPlanId?.value = id;
//   }
//
//   /// Current selected plan
//   SubscriptionPlan? get currentPlan {
//     if (plans.isEmpty || selectedPlanId == null) return null;
//     return plans.firstWhereOrNull(
//           (p) => p.id == selectedPlanId!.value,
//     );
//   }
//
//   Future<void> fetchPlans() async {
//     try {
//       isLoading.value = true;
//
//       final response = await apiService.performGetRequest(
//         endPoint: ApiConstants.subscriptionInformation,
//         successFromJson: (json) {
//           final List list = json["data"];
//           return list.map((e) => SubscriptionPlan.fromJson(e)).toList();
//         },
//         errorFromJson: (_) => <SubscriptionPlan>[],
//       );
//
//       plans.value = List<SubscriptionPlan>.from(response);
//
//       /// 🔥 Auto select first plan
//       if (plans.isNotEmpty) {
//         selectedPlanId?.value = plans.first.id;
//       }
//     } catch (e) {
//       print("❌ fetchPlans error: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }




import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/subscription_plans_model.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';

import '../../../admin_subscription_plan/admin_sub_controller.dart';
import '../../../admin_subscription_plan/admin_subscription_plan_model.dart';

import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/subscription_plans_model.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';

import '../../../admin_subscription_plan/admin_sub_controller.dart';

class SubscriptionController extends GetxController {
  RxList<SubscriptionPlan> plans = <SubscriptionPlan>[].obs;
  RxBool isLoading = false.obs;

  /// 🔹 admin controller reference
  late adminSubscriptionPlansController adminPlanCtrl;

  /// 🔥 current recruiter plan id (HomeScreen la set pannadhu)
  int? currentPlanId;

  /// selected upgrade plan
  RxInt selectedPlanId = 0.obs;

  @override
  void onInit() {
    super.onInit();

    /// ✅ SAFE place to access other controller
    adminPlanCtrl = Get.find<adminSubscriptionPlansController>();
    currentPlanId = adminPlanCtrl.currentPlanId;

    fetchPlans();
  }

  void selectPlanById(int id) {
    selectedPlanId.value = id;
  }

  SubscriptionPlan? get currentPlan {
    if (plans.isEmpty) return null;
    return plans.firstWhereOrNull(
          (p) => p.id == selectedPlanId.value,
    );
  }

  Future<void> fetchPlans() async {
    try {
      isLoading.value = true;

      final response = await apiService.performGetRequest(
        endPoint: ApiConstants.subscriptionInformation,
        successFromJson: (json) {
          final List list = json["data"];

          return list
              .map((e) => SubscriptionPlan.fromJson(e))
              .where((plan) {
            // ❌ remove FREE plan
            if (plan.price == 0.0) return false;

            // ❌ remove CURRENT recruiter plan
            if (currentPlanId != null && plan.id == currentPlanId) {
              return false;
            }

            return true;
          }).toList();
        },
        errorFromJson: (_) => <SubscriptionPlan>[],
      );

      plans.value = List<SubscriptionPlan>.from(response);

      /// auto select first available plan
      if (plans.isNotEmpty) {
        selectedPlanId.value = plans.first.id;
      }
    } catch (e) {
      print("❌ fetchPlans error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

