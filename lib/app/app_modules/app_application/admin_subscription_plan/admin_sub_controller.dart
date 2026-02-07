import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../app_repositories/firebase/firebase_service.dart';
import 'admin_subscription_plan_model.dart';

// class adminSubscriptionPlansController extends GetxController {
//   /// key = lowercase plan name
//   final Map<String, AdminSubscriptionPlan> plansMap = {};
//
//   bool isLoaded = false;
//
//   Future<void> fetchAdminPlans() async {
//     if (isLoaded) return; // 🔒 only once
//
//     final res = await apiService.performGetRequest(
//       endPoint: "/api/admin-subscription-information",
//       successFromJson: (data) {
//         final List list = data['data'];
//
//         for (var item in list) {
//           final plan = AdminSubscriptionPlan.fromJson(item);
//           plansMap[plan.name.toLowerCase()] = plan;
//         }
//
//         isLoaded = true;
//         update();
//         return data;
//       },
//       errorFromJson: (e) => e,
//     );
//   }
//
//   AdminSubscriptionPlan? getPlan(String name) {
//     return plansMap[name.toLowerCase()];
//   }
// }


// class adminSubscriptionPlansController extends GetxController {
//   final Map<int, AdminSubscriptionPlan> plansById = {};
//
//   bool isLoaded = false;
//
//   Future<void> fetchAdminPlans() async {
//     if (isLoaded) return;
//
//     await apiService.performGetRequest(
//       endPoint: "/api/admin-subscription-information",
//       successFromJson: (data) {
//         final List list = data['data'];
//
//         for (var item in list) {
//           final plan = AdminSubscriptionPlan.fromJson(item);
//           plansById[plan.id] = plan; // 🔥 ONLY ID
//         }
//
//         isLoaded = true;
//         update();
//         return data;
//       },
//       errorFromJson: (e) => e,
//     );
//   }
//
//   AdminSubscriptionPlan? getPlanById(int id) {
//     return plansById[id];
//   }
// }


// class adminSubscriptionPlansController extends GetxController {
//   final Map<int, AdminSubscriptionPlan> plansById = {};
//
//   bool isLoaded = false;
//
//   /// ✅ CURRENT RECRUITER PLAN ID
//   int? currentPlanId;
//
//   void setCurrentPlanId(int id) {
//     currentPlanId = id;
//     update();
//   }
//
//   AdminSubscriptionPlan? get currentPlan {
//     if (currentPlanId == null) return null;
//     return plansById[currentPlanId];
//   }
//
//   Future<void> fetchAdminPlans() async {
//     if (isLoaded) return;
//
//     await apiService.performGetRequest(
//       endPoint: "/api/admin-subscription-information",
//       successFromJson: (data) {
//         final List list = data['data'];
//
//         for (var item in list) {
//           final plan = AdminSubscriptionPlan.fromJson(item);
//           plansById[plan.id] = plan;
//         }
//
//         isLoaded = true;
//         update();
//         return data;
//       },
//       errorFromJson: (e) => e,
//     );
//   }
//
//   AdminSubscriptionPlan? getPlanById(int id) {
//     return plansById[id];
//   }
// }


class adminSubscriptionPlansController extends GetxController {
  final Map<int, AdminSubscriptionPlan> plansById = {};

  bool isLoaded = false;

  int? currentPlanId;

  /// 🔹 Reactive value to store show_contact_details
  final RxBool canShowContactDetails = false.obs;

  void setCurrentPlanId(int id) {
    currentPlanId = id;

    // Plan fetch பண்ணி, showContactDetails update பண்ணு
    final plan = getPlanById(id);
    canShowContactDetails.value = plan?.limits.showContactDetails ?? false;

    update(); // Getx update
  }

  AdminSubscriptionPlan? get currentPlan {
    if (currentPlanId == null) return null;
    return plansById[currentPlanId];
  }

  Future<void> fetchAdminPlans() async {
    if (isLoaded) return;

    await apiService.performGetRequest(
      endPoint: "/api/admin-subscription-information",
      successFromJson: (data) {
        final List list = data['data'];

        for (var item in list) {
          final plan = AdminSubscriptionPlan.fromJson(item);
          plansById[plan.id] = plan;
        }

        isLoaded = true;
        update();
        return data;
      },
      errorFromJson: (e) => e,
    );
  }

  AdminSubscriptionPlan? getPlanById(int id) {
    return plansById[id];
  }
}
