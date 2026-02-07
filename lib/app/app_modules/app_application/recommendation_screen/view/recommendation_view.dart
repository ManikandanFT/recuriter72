import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_premiumPlan_dailog_widget/app_custom_premiumPlan_widget.dart';
import '../../subscription/subscription_plans/controller/subscription_plans_controller.dart';
import '../controller/recommendation_controller.dart';

// class RecommendationView extends GetView<RecommendationController> {
//   const RecommendationView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.lightBackgroundColor,
//       appBar: const AppCustomAppbarWidget(
//         title: AppStrings.recommendation,
//         showBackButton: true,
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         return ListView.builder(
//           controller: controller.scrollController,
//           physics: const BouncingScrollPhysics(),
//           padding: const EdgeInsets.only(bottom: 120),
//           itemCount: controller.recommendedUsers.length +
//               (controller.isLoadingMore.value ? 1 : 0) +
//               (controller.planName == "Pro" ? 1 : 0),
//           itemBuilder: (context, index) {
//
//             // 🔹 Applicant cards
//             if (index < controller.recommendedUsers.length) {
//               final user = controller.recommendedUsers[index];
//               return AppCustomApplicantCardWidget(
//                 name: user.name,
//                 address: user.city,
//                 showRequestOption: true,
//                 isRequested: user.requested,
//                 imageUrl: user.profileImg,
//                 onTapArrow: () async {
//                   final result = await Get.toNamed(
//                     AppRoutes.requesttoapply,
//                     arguments: {
//                       "job_post_id": controller.jobId,
//                       "user": user,
//                     },
//                   );
//
//                   if (result == true) {
//                     controller.updateRequestStatus(index, true);
//                   }
//                 },
//               );
//             }
//
//             // 🔹 Pagination loader (Enterprise)
//             if (controller.isLoadingMore.value &&
//                 index == controller.recommendedUsers.length) {
//               return const Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Center(child: CircularProgressIndicator()),
//               );
//             }
//
//             // 🔹 Pro plan → View More
//             if (controller.planName == "Pro") {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 20),
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: () {
//                       showSimpleConfirmDialog(
//                         context: Get.context!,
//                         title: "Unlock Unlimited AI Matches",
//                         boldMessage:
//                         "AI recommendations are limited on your Pro plan.",
//                         lightMessage:
//                         "Upgrade to Enterprise to unlock unlimited AI-matched candidates.",
//                         okText: AppStrings.viewPlans,
//                         cancelText: AppStrings.maybeLater,
//                       );
//                     },
//                     child: const Text(
//                       "View More",
//                       style: TextStyle(
//                         color: Color(0xFF2ECC71),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }
//
//             return const SizedBox.shrink();
//           },
//         );
//       }),
//
//       // body:
//       //
//       // Obx(
//       //       () => controller.isLoading.value
//       //       ? const Center(child: CircularProgressIndicator())
//       //       : SingleChildScrollView(
//       //     physics: const BouncingScrollPhysics(),
//       //     child: Column(
//       //       crossAxisAlignment: CrossAxisAlignment.start,
//       //       children: [
//       //         ListView.builder(
//       //           controller: controller.scrollController,
//       //           physics: const BouncingScrollPhysics(),
//       //           itemCount: controller.recommendedUsers.length +
//       //               (controller.isLoadingMore.value ? 1 : 0),
//       //           itemBuilder: (context, index) {
//       //             if (index == controller.recommendedUsers.length) {
//       //               return const Padding(
//       //                 padding: EdgeInsets.all(16),
//       //                 child: Center(child: CircularProgressIndicator()),
//       //               );
//       //             }
//       //
//       //             final user = controller.recommendedUsers[index];
//       //             return AppCustomApplicantCardWidget(
//       //               name: user.name,
//       //               address: user.city,
//       //               showRequestOption: true,
//       //               isRequested: user.requested,
//       //               imageUrl: user.profileImg,
//       //               onTapArrow: () async {
//       //                 final result = await Get.toNamed(
//       //                   AppRoutes.requesttoapply,
//       //                   arguments: {
//       //                     "job_post_id": controller.jobId,
//       //                     "user": user,
//       //                   },
//       //                 );
//       //
//       //                 if (result == true) {
//       //                   controller.updateRequestStatus(index, true);
//       //                 }
//       //               },
//       //             );
//       //           },
//       //         ),
//       //
//       //         // ListView.builder(
//       //         //   shrinkWrap: true,
//       //         //   physics: const NeverScrollableScrollPhysics(),
//       //         //   itemCount: controller.recommendedUsers.length > controller.displayLimit.value
//       //         //       ? controller.displayLimit.value
//       //         //       : controller.recommendedUsers.length,
//       //         //   itemBuilder: (context, index) {
//       //         //     final user = controller.recommendedUsers[index];
//       //         //     return AppCustomApplicantCardWidget(
//       //         //       name: user.name,
//       //         //       address: user.city,
//       //         //       showRequestOption: true,
//       //         //       isRequested: user.requested,
//       //         //       imageUrl: user.profileImg,
//       //         //       onTapArrow: () async {
//       //         //         final result = await Get.toNamed(
//       //         //           AppRoutes.requesttoapply,
//       //         //           arguments: {
//       //         //             "job_post_id": controller.jobId,
//       //         //             "user": user,
//       //         //           },
//       //         //         );
//       //         //
//       //         //         if (result == true) {
//       //         //           controller.updateRequestStatus(index, true);
//       //         //         }
//       //         //       },
//       //         //     );
//       //         //   },
//       //         // ),
//       //
//       //         const SizedBox(height: 20),
//       //
//       //         // if (controller.planName == "Pro" ||
//       //         //     controller.recommendedUsers.length > controller.displayLimit.value)
//       //         //   Center(
//       //         //     child: GestureDetector(
//       //         //       onTap: () {
//       //         //
//       //         //         if(controller.planName == "Pro"){
//       //         //
//       //         //           final sc = Get.put(SubscriptionController());
//       //         //           showSimpleConfirmDialog(
//       //         //                 context: Get.context!,
//       //         //                 title: "Unlock Unlimited AI Matches",
//       //         //                 boldMessage: "AI recommendations are limited on your Pro plan.",
//       //         //                 lightMessage: "Upgrade to Enterprise to unlock unlimited AI-matched candidates.",
//       //         //                 okText: AppStrings.viewPlans,
//       //         //                 cancelText: AppStrings.maybeLater,
//       //         //                 onOk: () {
//       //         //                   // Navigate to pricing
//       //         //                   // Get.toNamed(AppRoutes.pricingPlanScreen);
//       //         //                 },
//       //         //               );
//       //         //
//       //         //         }
//       //         //         else{
//       //         //           controller.showAllUsers();
//       //         //         }
//       //         //
//       //         //
//       //         //       },
//       //         //       child: Container(
//       //         //         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//       //         //         decoration: BoxDecoration(
//       //         //           color: Colors.transparent, // background if needed
//       //         //           borderRadius: BorderRadius.circular(4),
//       //         //         ),
//       //         //         child: Row(
//       //         //           mainAxisSize: MainAxisSize.min,
//       //         //           children: [
//       //         //             Text(
//       //         //               "View More",
//       //         //               style: TextStyle(
//       //         //                 fontFamily: 'Urbanist',
//       //         //                 fontWeight: FontWeight.w500,
//       //         //                 fontSize: 14,
//       //         //                 height: 1.4, // line height 140%
//       //         //                 color: const Color(0xFF2ECC71),
//       //         //               ),
//       //         //             ),
//       //         //             const SizedBox(width: 3),
//       //         //             Transform(
//       //         //               alignment: Alignment.center,
//       //         //               transform: Matrix4.rotationY(3.1416), // flip horizontally
//       //         //               child: Icon(
//       //         //                 Icons.arrow_back,
//       //         //                 size: 16,
//       //         //                 color: const Color(0xFF2ECC71),
//       //         //               ),
//       //         //             ),
//       //         //           ],
//       //         //         ),
//       //         //       ),
//       //         //     ),
//       //         //   ),
//       //               if (controller.planName == "Pro")
//       //                 Center(
//       //                   child: GestureDetector(
//       //                     onTap: () {
//       //                       showSimpleConfirmDialog(
//       //                         context: Get.context!,
//       //                         title: "Unlock Unlimited AI Matches",
//       //                         boldMessage:
//       //                             "AI recommendations are limited on your Pro plan.",
//       //                         lightMessage:
//       //                             "Upgrade to Enterprise to unlock unlimited AI-matched candidates.",
//       //                         okText: AppStrings.viewPlans,
//       //                         cancelText: AppStrings.maybeLater,
//       //                       );
//       //                     },
//       //                     child: Text(
//       //                       "View More",
//       //                       style: TextStyle(
//       //                         color: Color(0xFF2ECC71),
//       //                         fontWeight: FontWeight.w500,
//       //                       ),
//       //                     ),
//       //                   ),
//       //                 ),
//       //
//       //               const SizedBox(height: 100),
//       //
//       //       ],
//       //     ),
//       //   ),
//       // ),
//     );
//   }
// }

class RecommendationView extends GetView<RecommendationController> {
  const RecommendationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackgroundColor,
      appBar: const AppCustomAppbarWidget(
        title: AppStrings.recommendation,
        showBackButton: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          controller: controller.scrollController,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 120),
          itemCount: controller.recommendedUsers.length +
              (controller.isLoadingMore.value ? 1 : 0) +
              (controller.aiLimit.value != null ? 1 : 0),
          itemBuilder: (context, index) {

            /// 🔹 Applicant Card
            if (index < controller.recommendedUsers.length) {
              final user = controller.recommendedUsers[index];
              return AppCustomApplicantCardWidget(
                name: user.name,
                address: user.city,
                showRequestOption: true,
                isRequested: user.requested,
                imageUrl: user.profileImg,
                onTapArrow: () async {
                  final result = await Get.toNamed(
                    AppRoutes.requesttoapply,
                    arguments: {
                      "job_post_id": controller.jobId,
                      "user": user,
                    },
                  );

                  if (result == true) {
                    controller.updateRequestStatus(index, true);
                  }
                },
              );
            }

            /// 🔹 Pagination Loader (Unlimited plans only)
            if (controller.isLoadingMore.value &&
                index == controller.recommendedUsers.length) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            /// 🔹 View More (Limited AI plans)
            if (controller.aiLimit.value != null) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      showSimpleConfirmDialog(
                        context: Get.context!,
                        title: "Unlock Unlimited AI Matches",
                        boldMessage:
                        "AI recommendations are limited on your current plan.",
                        lightMessage:
                        "Upgrade to unlock unlimited AI-matched candidates.",
                        okText: AppStrings.viewPlans,
                        cancelText: AppStrings.maybeLater,
                      );
                    },
                    child: const Text(
                      "View More",
                      style: TextStyle(
                        color: Color(0xFF2ECC71),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        );
      }),
    );
  }
}
