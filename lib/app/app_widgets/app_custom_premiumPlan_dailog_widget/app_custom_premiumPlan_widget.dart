// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
//
// import '../../app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
// import '../../app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';
//
// Future<T?> showSimpleConfirmDialog<T>({
//   required BuildContext context,
//   String? title,
//   Widget? icon,
//   required String boldMessage,
//   String? lightMessage,
//   String okText = AppStrings.viewPlans,
//   String cancelText = AppStrings.maybeLater,
//   VoidCallback? onOk,
//   VoidCallback? onCancel,
//   bool barrierDismissible = true,
// }) {
//   return showDialog<T>(
//     context: context,
//     barrierDismissible: barrierDismissible,
//     builder: (_) {
//       return Dialog(
//         backgroundColor: AppColors.whiteColor,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(18),
//         ),
//         insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               /// Title with small image
//               if (title != null) ...[
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     icon ??
//                         Image.asset(
//                           AppImages.glitterImage,
//                           height: 20,
//                           width: 20,
//                         ),
//                     const SizedBox(width: 4),
//
//                     /// 👇 This makes title stay in ONE LINE & auto scale
//                     Flexible(
//                       child: FittedBox(
//                         fit: BoxFit.scaleDown, // Auto resize
//                         child: AppCustomTextWidget(
//                           text: title,
//                           fontSize: 20,
//                           fontWeight: FontWeight.w700,
//                           color: AppColors.black,
//                           textAlign: TextAlign.center,
//                           overflow: TextOverflow.visible,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 14),
//               ],
//
//               /// Bold Message
//               AppCustomTextWidget(
//                 text: boldMessage,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.darkGreyColor,
//                 textAlign: TextAlign.center,
//                 overflow: TextOverflow.visible,
//               ),
//
//               const SizedBox(height: 14),
//
//               /// Light Message
//               if (lightMessage != null) ...[
//                // const SizedBox(height: 8),
//                 AppCustomTextWidget(
//                   text: lightMessage,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.text,
//                   textAlign: TextAlign.center,
//                   overflow: TextOverflow.visible,
//                 ),
//               ],
//
//               const SizedBox(height: 20),
//
//               /// OK Button (View Plans)
//               SizedBox(
//                 width: double.infinity,
//                 child: AppCustomElevatedButtonWidget(
//                   buttonName: okText,
//
// <<<<<<< HEAD
//                   onPressed: () async {
//                     // Get HomeScreenController to access the recruiter plan
//                     final homeController = Get.isRegistered<HomeScreenController>()
//                         ? Get.find<HomeScreenController>()
//                         : Get.put(HomeScreenController());
// =======
//                    // final subController = Get.find<SubscriptionController>();
//                     final subController = Get.put(SubscriptionController(), permanent: false);
//
//                     final current = subController.currentPlan;
// >>>>>>> 2dec
//
//                     // Make sure school details are loaded
//                     if (homeController.recruiterPlan.isEmpty) {
//                       await homeController.fetchSchoolDetails();
//                     }
//
// <<<<<<< HEAD
//                     // Get the current plan name
//                     final currentPlanName = homeController.recruiterPlan.toLowerCase();
//                     print("📊 User's Current Plan from API: $currentPlanName");
//
//                     // Check plan type and navigate accordingly
//                     if (currentPlanName == "free") {
//                       // Free plan - show subscription dialog
//                       Get.put(SubscriptionController()); // Ensure controller is registered
//                       Get.dialog(const SubscriptionDialog());
//                     } else if (currentPlanName == "pro" || currentPlanName == "enterprise") {
//                       // Pro or Enterprise plan - go to upgrade page
//                       Get.toNamed(AppRoutes.upgradeSubscription);
//                     } else {
//                       // Default fallback
//                       print("⚠️ Unknown plan type: $currentPlanName");
// =======
//
//                     if (current.name.toLowerCase() == "free") {
// >>>>>>> 2dec
//                       Get.put(SubscriptionController());
//                       Get.dialog(const SubscriptionDialog());
//                     }
//                   },
//
//                   // onPressed: () {
//                   //   final subController = Get.isRegistered<SubscriptionController>()
//                   //       ? Get.find<SubscriptionController>()
//                   //       : Get.put(SubscriptionController());
//                   //
//                   //   final current = subController.currentPlan;
//                   //
//                   //    if (current == null) {
//                   //      print("❌ No current plan found!");
//                   //
//                   //      Get.dialog(SubscriptionDialog());
//                   //      return;
//                   //    }
//                   //
//                   //                     print("🟦 Current Plan Name: ${current.name}");
//                   //                     print("🟦 Current Plan Lowercase: ${current.name.toLowerCase()}");
//                   //                     print("🟦 Full Plan Object: $current");
//                   //
//                   //   if (current.name.toLowerCase() == "free") {
//                   //     Get.dialog(SubscriptionDialog());
//                   //   } else {
//                   //     Get.toNamed(AppRoutes.upgradeSubscription);
//                   //   }
//                   // },
//
//                   // onPressed: () {
//                   //
//                   //   final subController = Get.find<SubscriptionController>();
//                   //   final current = subController.currentPlan;
//                   //
//                   //   if (current == null) {
//                   //     print("❌ No current plan found!");
//                   //     return;
//                   //   }
//                   //
//                   //   print("🟦 Current Plan Name: ${current.name}");
//                   //   print("🟦 Current Plan Lowercase: ${current.name.toLowerCase()}");
//                   //   print("🟦 Full Plan Object: $current");
//                   //
//                   //   if (current.name.toLowerCase() == "free") {
//                   //     // Get.put(SubscriptionController());
//                   //     Get.dialog(SubscriptionDialog());
//                   //   } else {
//                   //     // PRO → Move to upgrade subscription screen
//                   //     Get.toNamed(AppRoutes.upgradeSubscription);
//                   //   }
//                   // },
//
//
//                   // onPressed: () {
//                   //   Get.toNamed(AppRoutes.upgradeSubscription);
//                   //   //  Get.put(SubscriptionController());
//                   //   // Get.dialog(const SubscriptionDialog());
//                   // },
//
//                 ),
//               ),
//
//               const SizedBox(height: 10),
//
//               /// Cancel Button (Maybe Later)
//               SizedBox(
//                 width: double.infinity,
//                 height: 40,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.whiteColor,
//                     side: BorderSide(color: AppColors.border),
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(22),
//                     ),
//                   ),
//                   onPressed: () {
//                     Get.back();
//                   },
//                   child: AppCustomTextWidget(
//                     text: cancelText,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w400,
//                     color: AppColors.text,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

import '../../app_modules/app_application/admin_subscription_plan/ActiveSubscriptionController.dart';
import '../../app_modules/app_application/admin_subscription_plan/admin_sub_controller.dart';
import '../../app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
import '../../app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';

Future<T?> showSimpleConfirmDialog<T>({
  required BuildContext context,
  String? title,
  Widget? icon,
  required String boldMessage,
  String? lightMessage,
  String okText = AppStrings.viewPlans,
  String cancelText = AppStrings.maybeLater,
  VoidCallback? onOk,
  VoidCallback? onCancel,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (_) {
      return Dialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Title with small image
              if (title != null) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    icon ??
                        Image.asset(
                          AppImages.glitterImage,
                          height: 20,
                          width: 20,
                        ),
                    const SizedBox(width: 4),

                    /// 👇 This makes title stay in ONE LINE & auto scale
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown, // Auto resize
                        child: AppCustomTextWidget(
                          text: title,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.black,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),
              ],

              /// Bold Message
              AppCustomTextWidget(
                text: boldMessage,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGreyColor,
                textAlign: TextAlign.center,
                overflow: TextOverflow.visible,
              ),

              const SizedBox(height: 14),

              /// Light Message
              if (lightMessage != null) ...[
                // const SizedBox(height: 8),
                AppCustomTextWidget(
                  text: lightMessage,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                ),
              ],

              const SizedBox(height: 20),

              /// OK Button (View Plans)
              SizedBox(
                width: double.infinity,
                child: AppCustomElevatedButtonWidget(
                  buttonName: okText,


                    onPressed: () {
                      final activeCtrl = Get.find<ActiveSubscriptionController>();
                      final adminCtrl = Get.find<adminSubscriptionPlansController>();

                      final active = activeCtrl.activePlan.value;

                      if (active == null) {
                        Get.put(SubscriptionController());
                        Get.dialog(const SubscriptionDialog());
                        return;
                      }

                      // 🔹 Get admin-defined plan using ID (NO HARD CODE)
                      final adminPlan = adminCtrl.getPlanById(active.id);

                      if (adminPlan == null) {
                        Get.put(SubscriptionController());
                        Get.dialog(const SubscriptionDialog());
                        return;
                      }

                      // 🔹 FREE PLAN (price-based, not name-based)
                      if (adminPlan.isFree) {
                        Get.put(SubscriptionController());
                        Get.dialog(const SubscriptionDialog());
                        return;
                      }

                      // 🔹 EXPIRED PAID PLAN
                      if (activeCtrl.isPlanExpired) {
                        Get.toNamed(AppRoutes.renewSubscription);
                        return;
                      }

                      // ✅ PAID + ACTIVE
                      Get.toNamed(AppRoutes.manageSubscriptionPlans);
                    }


                  // onPressed: () {
                    //   final activeCtrl = Get.find<ActiveSubscriptionController>();
                    //
                    //   print("🟢 PLAN: ${activeCtrl.activePlan.value?.name}");
                    //   print("🟢 EXPIRED: ${activeCtrl.isPlanExpired}");
                    //
                    //   if (activeCtrl.activePlan.value == null) {
                    //     Get.dialog(const SubscriptionDialog());
                    //     return;
                    //   }
                    //
                    //   if (activeCtrl.isPlanExpired) {
                    //     Get.toNamed(AppRoutes.renewSubscription);
                    //     return;
                    //   }
                    //
                    //   Get.toNamed(AppRoutes.manageSubscriptionPlans);
                    // }



                  // onPressed: () async {
                  //   // Get HomeScreenController to access the recruiter plan
                  //   final homeController = Get.isRegistered<HomeScreenController>()
                  //       ? Get.find<HomeScreenController>()
                  //       : Get.put(HomeScreenController());
                  //
                  //   // Make sure school details are loaded
                  //   if (homeController.recruiterPlan != null) {
                  //     await homeController.fetchSchoolDetails();
                  //   }
                  //
                  //   // Get the current plan name
                  //   final currentPlanName = homeController.recruiterPlan;
                  //   print("📊 User's Current Plan from API: $currentPlanName");
                  //
                  //   // Check plan type and navigate accordingly
                  //   if (currentPlanName == "free") {
                  //     // Free plan - show subscription dialog
                  //     Get.put(SubscriptionController()); // Ensure controller is registered
                  //     Get.dialog(const SubscriptionDialog());
                  //   } else if (currentPlanName == "pro" || currentPlanName == "enterprise") {
                  //     // Pro or Enterprise plan - go to upgrade page
                  //     Get.toNamed(AppRoutes.upgradeSubscription);
                  //   } else {
                  //     // Default fallback
                  //     print("⚠️ Unknown plan type: $currentPlanName");
                  //     Get.put(SubscriptionController());
                  //     Get.dialog(const SubscriptionDialog());
                  //   }
                  //
                  // },

                ),
              ),

              const SizedBox(height: 10),

              /// Cancel Button (Maybe Later)
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.whiteColor,
                    side: BorderSide(color: AppColors.border),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  onPressed: () {
                    Get.back();
                  },
                  child: AppCustomTextWidget(
                    text: cancelText,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.text,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}