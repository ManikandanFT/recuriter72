import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../controller/PaymentController.dart';


class SubscriptionDialog extends StatelessWidget {
  const SubscriptionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubscriptionController>();
    final screenHeight = MediaQuery.of(context).size.height;

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.plans.isEmpty) {
        return const Center(child: Text("No plans available"));
      }

      final current = controller.currentPlan;
      if (current == null) {
        return const Center(child: Text("No matching plan"));
      }

      /// 🔥 Unlimited check (NOW CORRECT)
      final bool isUnlimited =
          current.limits.jobPostsPerMonth == null;

      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.greenAccent.shade100,
                AppColors.background,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, 0.2],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: screenHeight * 0.85),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// ---------------- TITLE ----------------
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        children: [
                          Text(
                            current.name,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 8),
                          Image.asset(
                            isUnlimited
                                ? AppIcons.enterpriseIcon
                                : AppIcons.proIcon,
                            height: 28,
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: const Icon(Icons.close),
                          )
                        ],
                      ),
                    ),

                    /// ---------------- DESCRIPTION ----------------
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        isUnlimited
                            ? AppStrings
                            .enterpriseDesignedForLeadingSchoolsDes
                            : AppStrings
                            .proMadeForGrowingSchoolsDes,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// ---------------- PLAN SELECTOR ----------------
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: controller.plans.map((plan) {
                            final bool isSelected =
                                controller.selectedPlanId.value ==
                                    plan.id;

                            return Expanded(
                              child: GestureDetector(
                                onTap: () =>
                                    controller.selectPlanById(plan.id),
                                child: Container(
                                  margin: const EdgeInsets.all(3),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.whiteColor
                                        : Colors.transparent,
                                    borderRadius:
                                    BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    plan.name,
                                    style: TextStyle(
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// ---------------- FEATURES ----------------
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: current.content
                            .map(
                              (e) => Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 6),
                            child: Row(
                              children: [
                                const Icon(Icons.check,
                                    size: 16,
                                    color:
                                    AppColors.primary),
                                const SizedBox(width: 8),
                                Expanded(child: Text(e)),
                              ],
                            ),
                          ),
                        )
                            .toList(),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// ---------------- PRICE ----------------
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Text(
                          "₹ ${current.price}",
                          style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 4),
                        Text("/ ${current.timespan}"),
                      ],
                    ),

                    /// ---------------- SUBSCRIBE ----------------
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: AppCustomElevatedButtonWidget(
                        buttonName: AppStrings.subscribe,
                        onPressed: () async {
                          final pc =
                          Get.put(PaymentController());
                          await pc.createOrderAndPay(
                            subscriptionId: current.id,
                          );
                        },
                      ),
                    ),

                    _termsRow(),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _termsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () =>
              Get.toNamed(AppRoutes.termsAndConditionsScreen),
          child: const Text(
            AppStrings.termsOfService,
            style:
            TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
        const Text("  ·  ",
            style: TextStyle(color: Colors.grey)),
        GestureDetector(
          onTap: () =>
              Get.toNamed(AppRoutes.privacyPolicyScreen),
          child: const Text(
            AppStrings.privacyPolicy,
            style:
            TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}


// class SubscriptionDialog extends StatelessWidget {
//   const SubscriptionDialog({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<SubscriptionController>();
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Obx(() {
//       if (controller.isLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       if (controller.plans.isEmpty) {
//         return const Center(child: Text("No plans available"));
//       }
//
//       final current = controller.currentPlan;
//       if (current == null) {
//         return const Center(child: Text("No matching plan"));
//       }
//
//       /// 🔥 Unlimited plan check (USER MODEL)
//       final bool isUnlimited = current.jobPostsPerMonth == null;
//
//
//       return Dialog(
//         backgroundColor: Colors.transparent,
//         insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//         child: DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Colors.greenAccent.shade100,
//                 AppColors.background,
//               ],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               stops: const [0, 0.2],
//             ),
//             borderRadius: BorderRadius.circular(22),
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(22),
//             child: ConstrainedBox(
//               constraints: BoxConstraints(maxHeight: screenHeight * 0.85),
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//
//                     /// ---------------- TITLE ----------------
//                     Padding(
//                       padding: const EdgeInsets.all(15),
//                       child: Row(
//                         children: [
//                           Text(
//                             current.name,
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Image.asset(
//                             isUnlimited
//                                 ? AppIcons.enterpriseIcon
//                                 : AppIcons.proIcon,
//                             height: 28,
//                           ),
//                           const Spacer(),
//                           GestureDetector(
//                             onTap: () => Get.back(),
//                             child: const Icon(Icons.close),
//                           )
//                         ],
//                       ),
//                     ),
//
//                     /// ---------------- DESCRIPTION ----------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 15),
//                       child: Text(
//                         isUnlimited
//                             ? AppStrings.enterpriseDesignedForLeadingSchoolsDes
//                             : AppStrings.proMadeForGrowingSchoolsDes,
//                         style: const TextStyle(fontSize: 14),
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// ---------------- PLAN SELECTOR (DYNAMIC) ----------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: Container(
//                         height: 42,
//                         decoration: BoxDecoration(
//                           color: Colors.green.shade50,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Row(
//                           children: controller.plans.map((plan) {
//                             final bool isSelected =
//                                 controller.selectedPlanId!.value == plan.id;
//
//                             return Expanded(
//                               child: GestureDetector(
//                                 onTap: () =>
//                                     controller.selectPlanById(plan.id),
//                                 child: Container(
//                                   margin: const EdgeInsets.all(3),
//                                   alignment: Alignment.center,
//                                   decoration: BoxDecoration(
//                                     color: isSelected
//                                         ? AppColors.whiteColor
//                                         : Colors.transparent,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Text(
//                                     plan.name,
//                                     style: TextStyle(
//                                       fontWeight: isSelected
//                                           ? FontWeight.w600
//                                           : FontWeight.w400,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 25),
//
//                     /// ---------------- SUBTITLE ----------------
//                     Text(
//                       isUnlimited
//                           ? AppStrings.enterpriseDesignedForLeadingSchools
//                           : AppStrings.proMadeForGrowingSchools,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     /// ---------------- FEATURES ----------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: current.content
//                             .map(
//                               (e) => Padding(
//                             padding:
//                             const EdgeInsets.symmetric(vertical: 6),
//                             child: Row(
//                               children: [
//                                 const Icon(Icons.check,
//                                     size: 16,
//                                     color: AppColors.primary),
//                                 const SizedBox(width: 8),
//                                 Expanded(child: Text(e)),
//                               ],
//                             ),
//                           ),
//                         )
//                             .toList(),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     /// ---------------- PRICE ----------------
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           "₹ ${current.price}",
//                           style: const TextStyle(
//                             fontSize: 34,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(width: 4),
//                         Text("/ ${current.timespan}"),
//                       ],
//                     ),
//
//                     /// ---------------- SUBSCRIBE ----------------
//                     Padding(
//                       padding: const EdgeInsets.all(20),
//                       child: AppCustomElevatedButtonWidget(
//                         buttonName: AppStrings.subscribe,
//                         onPressed: () async {
//                           final pc = Get.put(PaymentController());
//                           await pc.createOrderAndPay(
//                             subscriptionId: current.id,
//                           );
//                         },
//                       ),
//                     ),
//
//                     _termsRow(),
//                     const SizedBox(height: 15),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
//
//   Widget _termsRow() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         GestureDetector(
//           onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
//           child: const Text(
//             AppStrings.termsOfService,
//             style: TextStyle(fontSize: 12, color: Colors.grey),
//           ),
//         ),
//         const Text("  ·  ", style: TextStyle(color: Colors.grey)),
//         GestureDetector(
//           onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
//           child: const Text(
//             AppStrings.privacyPolicy,
//             style: TextStyle(fontSize: 12, color: Colors.grey),
//           ),
//         ),
//       ],
//     );
//   }
// }


// class SubscriptionDialog extends StatelessWidget {
//   const SubscriptionDialog({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<SubscriptionController>();
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Obx(() {
//       if (controller.isLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       if (controller.plans.isEmpty) {
//         return const Center(child: Text("No plans available"));
//       }
//
//       if (controller.isProLimited.value &&
//           controller.selectedPlan.value == "Pro") {
//         controller.selectPlan("Enterprise");
//       }
//
//       final current = controller.currentPlan;
//       if (current == null) {
//         return const Center(child: Text("No matching plan"));
//       }
//
//       final bool isEnterprise =
//           controller.selectedPlan.value.toLowerCase() == "enterprise";
//
//       return Dialog(
//
//         backgroundColor: Colors.transparent,
//         insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//         child: DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Colors.greenAccent.shade100,
//                 AppColors.background,
//               ],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               stops: const [0, 0.20],
//             ),
//             borderRadius: BorderRadius.circular(22),
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(22),
//             child: ConstrainedBox(
//               constraints: BoxConstraints(
//                 maxHeight: screenHeight * 0.85,
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // ------------------ Title + Close ------------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
//                       child: Row(
//                         children: [
//                           Text(
//                             current.name,
//                             style: TextStyle(
//                               fontSize: 20,
//                               color: AppColors.darkGreyColor,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//
//                           Image.asset(
//                             isEnterprise ? AppIcons.enterpriseIcon : AppIcons.proIcon,
//                             height: 30,
//                             width: 30,
//                           ),
//
//                           const Spacer(),
//
//                           GestureDetector(
//                             onTap: () => Get.back(),
//                             child: const Icon(Icons.close, size: 22, color: AppColors.darkGreyColor),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     // ------------------ Description ------------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 15),
//                       child: Text(
//                         isEnterprise
//                             ? AppStrings.enterpriseDesignedForLeadingSchoolsDes
//                             : AppStrings.proMadeForGrowingSchoolsDes,
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.darkGreyColor,
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     // ------------------ Toggle ------------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: Container(
//                         height: 42,
//                         decoration: BoxDecoration(
//                           color: Colors.green.shade50,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Stack(
//                           children: [
//                             Positioned(
//                               left: isEnterprise ? null : 3,
//                               right: isEnterprise ? 3 : null,
//                               top: 3,
//                               bottom: 3,
//                               child: Container(
//                                 width: (MediaQuery.of(context).size.width - 100) / 2,
//                                 decoration: BoxDecoration(
//                                   color: AppColors.whiteColor,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: GestureDetector(
//                                     onTap: controller.isProLimited.value
//                                         ? null            // ❌ Disable tap when Pro is limited
//                                         : () => controller.selectPlan("Pro"),
//                                     child: Opacity(
//                                       opacity: controller.isProLimited.value ? 0.4 : 1, // ❄ Freeze look
//                                       child: Center(
//                                         child: AppCustomTextWidget(
//                                           text: AppStrings.pro,
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w400,
//                                           color: AppColors.black,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//
//
//                                 ),
//                                 Expanded(
//                                   child: GestureDetector(
//                                     onTap: () => controller.selectPlan("Enterprise"),
//                                     child: const Center(
//                                       child: AppCustomTextWidget(
//                                         text: AppStrings.enterprise,
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w400,
//                                         color: AppColors.black,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 25),
//
//                     // ------------------ Subtitle ------------------
//                     Text(
//                       isEnterprise
//                           ? AppStrings.enterpriseDesignedForLeadingSchools
//                           : AppStrings.proMadeForGrowingSchools,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.darkGreyColor,
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     // ------------------ Feature List ------------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: current.content
//                             .map((e) => _benefitItem(e))
//                             .toList(),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     // ------------------ Price ------------------
//                     Row(
//
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//
//                         Text(
//                           "₹ ${current.price}",
//                           style: TextStyle(
//                             fontSize: 35,
//                             fontWeight: FontWeight.bold,
//                             color: AppColors.black,
//                           ),
//                         ),
//                         const SizedBox(width: 3),
//                         Text(
//                           "/ ${current.timespan}",
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     // ------------------ Subscribe Button ------------------
//                     Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//                       child: AppCustomElevatedButtonWidget(
//                         buttonName: AppStrings.subscribe,
//
//                         onPressed: () async {
//                           final pc = Get.put(PaymentController());
//
//                           print("🔥 Selected Subscription ID: ${current.id}");
//
//                           await pc.createOrderAndPay(subscriptionId: current.id);
//
//                           // pc.testSuccessFlow();
//                         },
//
//
//                         // onPressed: () {
//                         //   final pc = Get.put(PaymentController());
//                         //
//                         //   print("🔥 Selected Subscription ID: ${current.id}");
//                         //   // Convert rupees to paise (double → int)
//                         //   int amountInPaise = (double.parse(current.price.toString()) * 100).toInt();
//                         //   pc.openCheckout(
//                         //       amount: amountInPaise
//                         //   );
//                         //
//                         // },
//
//                         // onPressed: () async {
//                         //   final pc = Get.put(PaymentController());
//                         //
//                         //   // 1. Hit backend to create order
//                         //   final orderResponse = await apiService.performPostRequest(
//                         //     endPoint: "/api/create-razorpay-order",
//                         //     body: {
//                         //       "plan_id": current.id,
//                         //     },
//                         //   );
//                         //
//                         //   final String orderId = orderResponse["order_id"];
//                         //   final int amount = orderResponse["amount"]; // paise
//                         //
//                         //   // 2. Open Razorpay Checkout
//                         //   pc.openCheckout(
//                         //     orderId: orderId,
//                         //     amount: amount,
//                         //     userName: "Manikandan",
//                         //     userEmail: "mani@test.com",
//                         //     userPhone: "9876543210",
//                         //   );
//                         // },
//
//
//                         // onPressed: () {
//                         //   // TODO: call API subscription
//                         //   // Get.toNamed(AppRoutes.profileScreen);
//                         // },
//                       ),
//                     ),
//
//                     const SizedBox(height: 5),
//
//                     // ------------------ Terms & Privacy ------------------
//                     _termsRow(),
//
//                     const SizedBox(height: 15),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
//
//   // ------------------ BENEFIT ITEM ------------------
//   Widget _benefitItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Icon(Icons.check, color: AppColors.primary, size: 15),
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
//   // ------------------ TERMS ROW ------------------
//   Widget _termsRow() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
//               child: const AppCustomTextWidget(
//                 text: AppStrings.termsOfService,
//                 fontSize: 12,
//                 color: Colors.grey,
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//             Container(height: 1, width: 100, color: Colors.grey),
//           ],
//         ),
//         const Text("  ·  ", style: TextStyle(color: Colors.grey)),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
//               child: const AppCustomTextWidget(
//                 text: AppStrings.privacyPolicy,
//                 fontSize: 12,
//                 color: Colors.grey,
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//             Container(height: 1, width: 85, color: Colors.grey),
//           ],
//         ),
//       ],
//     );
//   }
// }