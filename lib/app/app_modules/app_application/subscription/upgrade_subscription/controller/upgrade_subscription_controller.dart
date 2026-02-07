
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/api_service/api_service.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/upgrade_subscription_model.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';

//
// class UpgradeSubscriptionController extends GetxController {
//   RxList<UpgradeSubscription> plans = <UpgradeSubscription>[].obs;
//  // RxList<SubscriptionPlan> plans = <SubscriptionPlan>[].obs;
//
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
//        // endPoint: "/api/recruiter-subscription-upgrade-summary/4",
//         endPoint: "/api/admin-subscription-information",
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




class UpgradeSubscriptionController extends GetxController {

  Rx<UpgradeSummaryResponse?> upgradeSummary = Rx<UpgradeSummaryResponse?>(null);
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUpgradeSummary();
  }

  Future<void> fetchUpgradeSummary() async {
    try {
      isLoading.value = true;

      final response = await apiService.performGetRequest(
        endPoint: ApiConstants.subscriptionSummary,
        successFromJson: (json) => UpgradeSummaryResponse.fromJson(json),
        errorFromJson: (json) {
          print("❌ API Error: $json");
          return null;
        },
      );

      if (response != null) {
        upgradeSummary.value = response;   // ⬅ save to Rx
      }

    } catch (e) {
      print("❌ fetchUpgradeSummary ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }
}








