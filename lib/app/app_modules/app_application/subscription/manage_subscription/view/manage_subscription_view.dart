//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/manage_subscription/controller/manage_subscription_controller.dart';
// import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
//
//
// class ManageSubscriptionScreen extends StatelessWidget {
//   const ManageSubscriptionScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ManageSubscriptionController>();
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppCustomAppbarWidget(
//         title: AppStrings.manageSubscription,
//           showBackButton: true,
//           onBackTap: () {
//             //Get.closeAllSnackbars();
//             Get.back();
//           }
//
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (controller.plans.isEmpty) {
//           return const Center(child: Text("No plans available"));
//         }
//
//         if (controller.currentPlan == null) {
//           return const Center(child: Text("No active subscription found"));
//         }
//
//         final current = controller.currentPlan!;
//
//         return SafeArea(
//         child:
//           SingleChildScrollView(
//           padding: const EdgeInsets.all(25),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // ---------------- PLAN + BADGE ----------------
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   AppCustomTextWidget(
//                     text: "Plan: ${current.name}",
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.darkGreyColor,
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 4),
//                     decoration: BoxDecoration(
//                       color: Colors.greenAccent.shade100,
//                       border: Border.all(
//                         color: AppColors.primary,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Center(
//                       child: AppCustomTextWidget(
//                         text: current.statusBadge,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.darkGreyColor,
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//
//               const SizedBox(height: 16),
//
//               // ---------------- PRICE ----------------
//               Row(
//                 children: [
//                   AppCustomTextWidget(
//                     text: "₹ ${current.price}",
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.darkGreyColor,
//                   ),
//                   AppCustomTextWidget(
//                     text: " / ${current.timespan}",
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.darkGreyColor,
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 12),
//
//               // ---------------- EXPIRY ----------------
//               Container(
//                 padding: EdgeInsets.all(4),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: AppColors.primary,
//                       width: 1,
//                     ),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   // child: Center(
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                    // mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.calendar_today, size: 16),
//                     const SizedBox(width: 6),
//                     AppCustomTextWidget(
//                       text: "Expires on ${current.expiresOn}",
//                       fontSize: 14,
//                       color: AppColors.darkGreyColor,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ],
//                 ),
//                 // )
//               ),
//
//
//               const SizedBox(height: 20),
//
//               // ---------------- FEATURES ----------------
//
//               const SizedBox(height: 8),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: current.content.map((e) => _benefitItem(e)).toList(),
//               ),
//
//
//
//               //const SizedBox(height: 180),
//               SizedBox(height: MediaQuery.of(context).size.height * 0.20),
//
//               //NOTE
//
//               AppCustomTextWidget(
//                   text: AppStrings.upgradeSubscriptionNote ,
//                   fontSize: 14,
//                   textAlign: TextAlign.center,
//                   overflow: TextOverflow.visible,
//                   color: AppColors.darkGreyColor,
//                   fontWeight: FontWeight.w400 ),
//               SizedBox(height: 10),
//
//               // ---------------- BUTTON ----------------
//               Center(
//                 child: _upgradeButton(current.name),
//               ),
//
//
//               const SizedBox(height: 20),
//
//               // ---------------- TERMS ----------------
//               _termsRow(),
//             ],
//           ),
//           ),
//         );
//       }),
//     );
//   }
//
//   // ---------------- CONDITIONAL BUTTON ----------------
//   // Widget _upgradeButton(String planName) {
//   //   String buttonText = "";
//   //   if (planName.toLowerCase() == "pro") {
//   //     buttonText = "Upgrade to Enterprise";
//   //
//   //   } else if (planName.toLowerCase() == "enterprise") {
//   //     buttonText = "Ok";
//   //
//   //   } else {
//   //     return const SizedBox();
//   //   }
//   //
//   //   return Center(
//   //   child: SizedBox(
//   //     width: double.infinity,
//   //       height: 40,
//   //       child:
//   //
//   //   ElevatedButton(
//   //     style: ElevatedButton.styleFrom(
//   //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//   //       backgroundColor: AppColors.primary,
//   //       foregroundColor: Colors.white,
//   //     ),
//   //     onPressed: () {
//   //    Get.toNamed(AppRoutes.upgradeSubscription);
//   //     },
//   //
//   //  child: Row(mainAxisSize: MainAxisSize.min,
//   //    children: [
//   //     Text(
//   //       buttonText,
//   //       style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//   //     ),
//   //      SizedBox(width: 2),
//   //      Image.asset(AppIcons.enterpriseIcon)
//   //   ]
//   //   )
//   //   )));
//   // }
//   // ---------------- CONDITIONAL BUTTON ----------------
//   Widget _upgradeButton(String planName) {
//     String plan = planName.toLowerCase();
//
//     // For any other plan → no button
//     if (plan != AppStrings.proForLogic && plan != AppStrings.enterpriseForLogic) {
//       return const SizedBox();
//     }
//
//     // --------------------- BUTTON UI ---------------------
//     return Center(
//       child: SizedBox(
//         width: double.infinity,
//         height: 40,
//         child: ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//           ),
//
//           // ----------- ON PRESSED CONDITIONS -----------
//           onPressed: () {
//             if (plan == AppStrings.proForLogic ) {
//               // Navigate only for PRO plan
//               Get.toNamed(AppRoutes.upgradeSubscription);
//             }
//             // For enterprise, do nothing (or you can add Get.back())
//           },
//
//           // ----------- BUTTON CHILD -----------
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 plan == AppStrings.proForLogic ? AppStrings.upgradeToEnterprise : AppStrings.ok,
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//               ),
//
//               // ----------- Show icon only for PRO plan -----------
//               if (plan == AppStrings.proForLogic) ...[
//                 const SizedBox(width: 6),
//                 Image.asset(AppIcons.enterpriseIcon),
//               ],
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//
//
//   Widget _benefitItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           const Icon(Icons.check, color: AppColors.primary, size: 16),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               text,
//               style: const TextStyle(fontSize: 14, color: Colors.black87),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _termsRow() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         GestureDetector(
//           onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
//           child: Column(
//             children: [
//               const AppCustomTextWidget(
//                 text: AppStrings.termsOfService,
//                 fontSize: 12,
//                 color: Colors.grey,
//                 fontWeight: FontWeight.w400,
//               ),
//               Container(height: 1, width: 100, color: Colors.grey),
//             ],
//           ),
//         ),
//         const Text("  ·  ", style: TextStyle(color: Colors.grey)),
//         GestureDetector(
//           onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
//           child: Column(
//             children: [
//               const AppCustomTextWidget(
//                 text: AppStrings.privacyPolicy,
//                 fontSize: 12,
//                 color: Colors.grey,
//                 fontWeight: FontWeight.w400,
//               ),
//               Container(height: 1, width: 85, color: Colors.grey),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/manage_subscription/controller/manage_subscription_controller.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';

class ManageSubscriptionScreen extends StatelessWidget {
  const ManageSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ManageSubscriptionController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.manageSubscription,
        showBackButton: true,
        onBackTap: () => Get.back(),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.plans.isEmpty) {
          return const Center(child: Text("No plans available"));
        }

        if (controller.currentPlan == null) {
          return const Center(child: Text("No active subscription found"));
        }

        final current = controller.currentPlan!;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ---------------- PLAN + BADGE ----------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppCustomTextWidget(
                      text: "Plan: ${current.name}",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkGreyColor,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent.shade100,
                        border: Border.all(
                          color: AppColors.primary,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: AppCustomTextWidget(
                          text: current.statusBadge,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkGreyColor,
                        ),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 16),

                // ---------------- PRICE ----------------
                Row(
                  children: [
                    AppCustomTextWidget(
                      text: "₹ ${current.price}",
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGreyColor,
                    ),
                    AppCustomTextWidget(
                     // text: " / ${current.timespan}",
                      text: "/ 6 months",  // TEMPORARY
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkGreyColor,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ---------------- EXPIRY ----------------
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.primary,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.calendar_today, size: 16),
                      const SizedBox(width: 6),
                      AppCustomTextWidget(
                        text: "Expires on ${current.expiresOn}",
                        fontSize: 14,
                        color: AppColors.darkGreyColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ---------------- FEATURES ----------------
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: current.content.map((e) => _benefitItem(e)).toList(),
                ),

                // --------------------------------------------
                // 🔥 FIXED HEIGHT FOR ALL MOBILES (UNIFORM GAP)
                // --------------------------------------------
                const SizedBox(height: 120),

                // NOTE
                // AppCustomTextWidget(
                //     text: AppStrings.upgradeSubscriptionNote,
                //     fontSize: 14,
                //     textAlign: TextAlign.center,
                //     overflow: TextOverflow.visible,
                //     color: AppColors.darkGreyColor,
                //     fontWeight: FontWeight.w400),
                // ---------------- SHOW NOTE ONLY FOR PRO ----------------
                if (current.name.toLowerCase() == AppStrings.proForLogic) ...[
                  AppCustomTextWidget(
                    text: AppStrings.upgradeSubscriptionNote,
                    fontSize: 14,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.visible,
                    color: AppColors.darkGreyColor,
                    fontWeight: FontWeight.w400,
                  ),
                  const SizedBox(height: 10),
                ],

               // const SizedBox(height: 10),

                // ---------------- BUTTON ----------------
                Center(child: _upgradeButton(current.name)),

                const SizedBox(height: 20),

                // ---------------- TERMS ----------------
                _termsRow(),
              ],
            ),
          ),
        );
      }),
    );
  }
  Widget _upgradeButton(String planName) {
    String plan = planName.toLowerCase();

    // For any other plan → no button
    if (plan != AppStrings.proForLogic && plan != AppStrings.enterpriseForLogic) {
      return const SizedBox();
    }

    // --------------------- BUTTON UI ---------------------
    return Center(
      child: SizedBox(
        width: double.infinity,
        height: 40,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),

          // ----------- ON PRESSED CONDITIONS -----------
    //       onPressed: () {
    //        // if (plan == AppStrings.proForLogic ) {
    //      if (plan == "pro") {
    //
    // // Navigate only for PRO plan
    //           Get.toNamed(AppRoutes.upgradeSubscription);
    //         }
    //        Get.back();
    //       },
          onPressed: () {
            if (plan == AppStrings.proForLogic) {
              // Navigate only for PRO
              Get.toNamed(AppRoutes.upgradeSubscription);
            }
            else if (plan == AppStrings.enterpriseForLogic){

              Get.back();
            }
          },


          // ----------- BUTTON CHILD -----------
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                plan == AppStrings.proForLogic ? AppStrings.upgradeToEnterprise : AppStrings.ok,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              // ----------- Show icon only for PRO plan -----------
              if (plan == AppStrings.proForLogic) ...[
                const SizedBox(width: 6),
                Image.asset(AppIcons.enterpriseIcon),
              ],
            ],
          ),
        ),
      ),
    );
  }


  Widget _benefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check, color: AppColors.primary, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: AppCustomTextWidget(text: text,
                fontSize: 14,
              overflow: TextOverflow.visible,
              fontWeight: FontWeight.w400,
              color: Colors.black87 ),
            // child: Text(
            //   text,
            //   style: const TextStyle(fontSize: 14, color: Colors.black87),
            // ),
          ),
        ],
      ),
    );
  }

  Widget _termsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
          child: Column(
            children: [
              const AppCustomTextWidget(
                text: AppStrings.termsOfService,
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
              Container(height: 1, width: 100, color: Colors.grey),
            ],
          ),
        ),
        const Text("  ·  ", style: TextStyle(color: Colors.grey)),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
          child: Column(
            children: [
              const AppCustomTextWidget(
                text: AppStrings.privacyPolicy,
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
              Container(height: 1, width: 85, color: Colors.grey),
            ],
          ),
        ),
      ],
    );
  }
}
