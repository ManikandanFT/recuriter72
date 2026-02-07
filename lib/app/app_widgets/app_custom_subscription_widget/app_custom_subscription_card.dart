import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_exports/app_exports.dart';
import '../../app_utils/app_icons/app_icons.dart';

class AppCustomSubscriptionCard extends StatelessWidget {
  final ProfileScreenController controller;

  const AppCustomSubscriptionCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {

      // final activePlan = controller.activePlan.value;
      // final planName = activePlan?.name ?? "Free";

      return controller.isSubscriptionActive.value
          ? _buildActiveSubscriptionContainer(controller)
          : _buildInactiveSubscriptionContainer(controller);
    });
  }

  /// ---------------- INACTIVE SUBSCRIPTION ----------------
  Widget _buildInactiveSubscriptionContainer(
      ProfileScreenController controller) {
    return GestureDetector(
      onTap: controller.onSubscriptionTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 3),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppCustomTextWidget(
              text: AppStrings.subscription,
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  /// ---------------- ACTIVE SUBSCRIPTION ----------------
  Widget _buildActiveSubscriptionContainer(
      ProfileScreenController controller) {
    final plan = controller.activePlan.value;
    final isExpired = controller.isPlanExpired; // <-- NEW

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header Row
    Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          // onTap: controller.isSubscriptionExpanded.toggle,  // 🔥 whole row reacts
          onTap: () {
            if (controller.activePlan.value?.price == 0) {
              controller.onSubscriptionTap(); // dialog
            } else {
              controller.isSubscriptionExpanded.toggle(); // paid → expand
            }
          },

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
       children: [

    /// Text
    AppCustomTextWidget(
      text: AppStrings.subscription,
      fontSize: 17,
      fontWeight: FontWeight.w500,
      color: AppColors.black,
    ),

    /// Icon (reactive)
    Obx(() {
    return Icon(
    controller.isSubscriptionExpanded.value
    ? Icons.keyboard_arrow_down
        : Icons.chevron_right,
    color: Colors.grey,
    );
    }),
    ],
    ),
    ),
    ),

    // Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //     children: [
        //
        //       AppCustomTextWidget(
        //         text: AppStrings.subscription,
        //         fontSize: 17,
        //         fontWeight: FontWeight.w500,
        //         color: AppColors.black,
        //       ),
        //            //Icon(
        //
        //       ///  Toggle Icon
        //       Obx(() {
        //         return GestureDetector(
        //           onTap: controller.isSubscriptionExpanded.toggle,
        //            child:
        //            Icon(
        //             controller.isSubscriptionExpanded.value
        //                 ? Icons.keyboard_arrow_down
        //                 : Icons.chevron_right,
        //             color: Colors.grey,
        //           ),
        //         );
        //       }
        //       ),
        //     ],
        //   ),
        // ),

        /// EXPANDED CARD
        Obx(() {
          if (!controller.isSubscriptionExpanded.value) {
            return const SizedBox.shrink();
          }

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.grey.withOpacity(0.2),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title row
                Row(
                  children: [
                    Image(image: AssetImage(AppIcons.gCrown)),
                    const SizedBox(width: 4),
                    const AppCustomTextWidget(
                      text: AppStrings.subscription,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                    const Spacer(),

                    /// STATUS BADGE (Active / Expired)
                    Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: isExpired
                            ? Colors.red.shade100
                            : Colors.greenAccent[100],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isExpired
                              ? Colors.red.shade300
                              : Colors.greenAccent.shade200
                        ),
                      ),
                      child: AppCustomTextWidget(
                        text: isExpired ? "Expired" : (plan?.statusBadge ?? ""),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                AppCustomTextWidget(
                  text: "Plan : ${plan?.name ?? "-"}",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
                const SizedBox(height: 4),

                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: controller.activePlan.value?.price?.toString() ?? "",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: "/${plan?.timespan ?? ""}",
                        style: TextStyle(

                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                /// EXPIRES ON (HIDE IF EXPIRED)
                if (!isExpired)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 14),
                        const SizedBox(width: 6),
                        AppCustomTextWidget(
                          text:
                          "Expires on ${plan?.expiresOn ?? ""}",
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        )
                      ],
                    ),
                  ),

                const SizedBox(height: 20),

                /// BUTTON CHANGES BASED ON EXPIRY
                SizedBox(
                  width: double.infinity,
                  child: AppCustomElevatedButtonWidget(
                    buttonName: isExpired
                        ? AppStrings.renewNow
                        : AppStrings.manageSubscription,
                    onPressed: () {
                      if (isExpired) {
                        Get.toNamed(AppRoutes.renewSubscription);
                      } else {
                        Get.toNamed(AppRoutes.manageSubscriptionPlans);
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}




// ACTUAL WORKING CODE BEFORE EXPIRES

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../app_exports/app_exports.dart';
// import '../../app_utils/app_icons/app_icons.dart';
//
// class AppCustomSubscriptionCard extends StatelessWidget {
//   final ProfileScreenController controller;
//
//   const AppCustomSubscriptionCard({super.key, required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return controller.isSubscriptionActive.value
//           ? _buildActiveSubscriptionContainer(controller)
//           : _buildInactiveSubscriptionContainer(controller);
//     });
//   }
//
//   /// ---------------- INACTIVE SUBSCRIPTION ----------------
//   Widget _buildInactiveSubscriptionContainer(
//       ProfileScreenController controller) {
//     return GestureDetector(
//       onTap: controller.onSubscriptionTap,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 3),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             AppCustomTextWidget(
//               text: AppStrings.subscription,
//               fontSize: 17,
//               fontWeight: FontWeight.w500,
//               color: AppColors.black,
//             ),
//             const Icon(Icons.chevron_right, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// ---------------- ACTIVE SUBSCRIPTION ----------------
//   Widget _buildActiveSubscriptionContainer(
//       ProfileScreenController controller) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// Header Row
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               AppCustomTextWidget(
//                 text: AppStrings.subscription,
//                 fontSize: 17,
//                 fontWeight: FontWeight.w500,
//                 color: AppColors.black,
//               ),
//
//               ///  Toggle Icon (Expand/Collapse)
//               Obx(() {
//                 return GestureDetector(
//                   onTap: controller.isSubscriptionExpanded.toggle,
//                   child: Icon(
//                     controller.isSubscriptionExpanded.value
//                         ? Icons.keyboard_arrow_down
//                         : Icons.chevron_right
//                     ,
//                     color: Colors.grey,
//                   ),
//                 );
//               }),
//             ],
//           ),
//         ),
//
//         ///  Big Container: Visible only when expanded
//         Obx(() {
//           if (!controller.isSubscriptionExpanded.value) {
//             return const SizedBox.shrink();
//           }
//
//
//           final plan = controller.activePlan.value;
//           return Container(
//             margin: const EdgeInsets.symmetric(horizontal: 14),
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   blurRadius: 10,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//               border: Border.all(color: Colors.grey.withOpacity(0.2)),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// Title row
//                 Row(
//                   children: [
//                     Image(image: AssetImage(AppIcons.gCrown)),
//                     const SizedBox(width: 4),
//                     const AppCustomTextWidget(
//                       text: AppStrings.subscription,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                     const Spacer(),
//
//
//                     /// Status
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 5),
//                       decoration: BoxDecoration(
//                         color: Colors.greenAccent[100],
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Colors.green.shade200),
//                       ),
//                       child:  AppCustomTextWidget(
//                         text:   controller.activePlan.value?.statusBadge ?? "",
//                         fontSize: 12,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 5),
//
//                 /// Plan Details
//                AppCustomTextWidget(
//                   text: "Plan : ${plan?.name ?? "-"}",
//                   fontSize: 14,
//                   fontWeight: FontWeight.w400,
//                   color: AppColors.black,
//                 ),
//                 const SizedBox(height: 4),
//
//                 RichText(
//                   text: TextSpan(
//                     children: [
//                        TextSpan(
//                          text: controller.activePlan.value?.price?.toString() ?? "",
//                          style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                       TextSpan(
//                         text:  "/${controller.activePlan.value?.timespan ?? ""}",
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 /// Expire Date Box
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 10, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.green.withOpacity(0.05),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: Colors.green, width: 1),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Icon(Icons.calendar_today_outlined, size: 14),
//                       const SizedBox(width: 6),
//                       AppCustomTextWidget(
//                         //text: "Expires on Jan 26, 2026",
//                         //text:   controller.activePlan.value?.expiresOn?? "",
//                         text:  "Expires on ${ controller.activePlan.value?.expiresOn?? ""}",
//                         fontSize: 12,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.black,
//                       )
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 /// Manage Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: AppCustomElevatedButtonWidget(
//                     buttonName: "Manage Subscription",
//                     onPressed: () {
//                       Get.toNamed(AppRoutes.manageSubscriptionPlans);
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//
//         }),
//       ],
//     );
//   }
// }
//
