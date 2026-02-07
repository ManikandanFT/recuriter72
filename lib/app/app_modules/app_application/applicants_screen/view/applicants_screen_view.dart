// import 'package:talent_force_recruiter/app/app_modules/app_application/applicants_screen/controller/applicants_screen_controller.dart';
// import 'package:flutter/material.dart';
// import '../../../../app_exports/app_exports.dart';
//
//
// class ApplicantsScreenView extends GetView<ApplicantsScreenController> {
//   const ApplicantsScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<ApplicantsScreenController>(
//       init: ApplicantsScreenController(),
//       builder: (controller) {
//         return Scaffold(
//           backgroundColor: AppColors.lightBackgroundColor,
//           appBar: AppCustomAppbarWidget(
//             title: AppStrings.viewApplicants,
//           ),
//
//           body: SingleChildScrollView(
//             physics: const BouncingScrollPhysics(),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 /// 🔹 Loader
//                 if (controller.isLoading.value)
//                   SizedBox(
//                     height: MediaQuery.of(context).size.height * 0.4,
//                     child: const Center(
//                       child: CircularProgressIndicator(),
//                     ),
//                   )
//
//                 /// 🔹 No Data
//                 else if (controller.jobList.isEmpty)
//                   SizedBox(
//                     height: MediaQuery.of(context).size.height * 0.4,
//                     child: Center(
//                       child: Image.asset(
//                         AppImages.noDataImage,
//                         width: MediaQuery.of(context).size.width * 0.6,
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                   )
//
//                 /// 🔹 Main Job List
//                 else ...[
//                     ListView.separated(
//                       physics: const NeverScrollableScrollPhysics(),
//                       shrinkWrap: true,
//                       itemCount: controller.jobList.length,
//                       itemBuilder: (context, index) {
//                         final job = controller.jobList[index];
//
//                         return AppCustomSchoolCardWidget(
//                           imageUrl: job.schoolImage.isNotEmpty
//                               ? job.schoolImage
//                               : 'https://via.placeholder.com/150',
//                           schoolName: job.schoolName,
//                           totalApplications: job.totalApplications,
//                           inProgressCount: job.inProgressApplications,
//                           date: job.postedDate,
//                           role: job.jobRole,
//                           onTap: () {
//                             Get.toNamed(
//                               AppRoutes.applicationinformation,
//                               arguments: {
//                                 'jobId': job.jobPostId,
//                                 'selectedTab': 0,
//                                 'planName': controller.planName.value
//                               },
//                             );
//                           },
//                         );
//                       },
//                       separatorBuilder: (context, index) =>
//                       const SizedBox(height: 20),
//                     ),
//                   ],
//
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:talent_force_recruiter/app/app_modules/app_application/applicants_screen/controller/applicants_screen_controller.dart';
import 'package:flutter/material.dart';
import '../../../../app_exports/app_exports.dart';

class ApplicantsScreenView extends GetView<ApplicantsScreenController> {
  const ApplicantsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ApplicantsScreenController>(
      init: ApplicantsScreenController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.lightBackgroundColor,
          appBar: AppCustomAppbarWidget(
            title: AppStrings.viewApplicants,
          ),
          body: controller.isInitialLoading
          // ✅ 1️⃣ Initial full-screen loader
              ? const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
              strokeWidth: 3,
            ),
          )

          // ✅ 2️⃣ No Data (ONLY after API finished)
              : controller.jobList.isEmpty
              ? Center(
            child: Image.asset(
              AppImages.applicantNoJob,
              width: MediaQuery.of(context).size.width * 0.6,
              fit: BoxFit.contain,
            ),
          )

          // ✅ 3️⃣ List + Pagination loader
              : ListView.separated(
            controller: controller.scrollController,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(top: 10, bottom: 70),
            itemCount: controller.jobList.length +
                (controller.isPaginationLoading ? 1 : 0),
            itemBuilder: (context, index) {
              // 🔹 Bottom pagination loader
              if (index == controller.jobList.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 3,
                    ),
                  ),
                );
              }

              final job = controller.jobList[index];
              return AppCustomSchoolCardWidget(
                imageUrl: job.schoolImage.isNotEmpty
                    ? job.schoolImage
                    : 'https://via.placeholder.com/150',
                schoolName: job.schoolName,
                totalApplications: job.totalApplications,
                inProgressCount: job.inProgressApplications,
                date: job.postedDate,
                role: job.jobRole,
                onTap: () {
                  Get.toNamed(
                    AppRoutes.applicationinformation,
                    arguments: {
                      'jobId': job.jobPostId,
                      'selectedTab': 0,
                      'planId': controller.activePlanId,
                    },
                  );
                },
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 20),
          ),


          // body: controller.isLoading.value
          //     ? SizedBox(
          //   height: MediaQuery.of(context).size.height * 0.4,
          //   child: const Center(
          //     child: CircularProgressIndicator(
          //       color: AppColors.primary,
          //       strokeWidth: 3,
          //     ),
          //
          //   ),
          // )
          //
          //     : controller.jobList.isEmpty
          //     ? SizedBox(
          //   height: MediaQuery.of(context).size.height * 0.4,
          //   child: Center(
          //     child: Image.asset(
          //       AppImages.noDataImage,
          //       width: MediaQuery.of(context).size.width * 0.6,
          //       fit: BoxFit.contain,
          //     ),
          //   ),
          // )

          /// ⭐ Main Scrollable List — FIXED
          //     : ListView.separated(
          //   controller: controller.scrollController,
          //   physics: const BouncingScrollPhysics(),
          //   padding: const EdgeInsets.only(
          //     top: 10,
          //     bottom: 70, // 👈 ensures last item fully visible
          //   ),
          //   itemCount: controller.jobList.length,
          //   itemBuilder: (context, index) {
          //     final job = controller.jobList[index];
          //
          //     return AppCustomSchoolCardWidget(
          //       imageUrl: job.schoolImage.isNotEmpty
          //           ? job.schoolImage
          //           : 'https://via.placeholder.com/150',
          //       schoolName: job.schoolName,
          //       totalApplications: job.totalApplications,
          //       inProgressCount: job.inProgressApplications,
          //       date: job.postedDate,
          //       role: job.jobRole,
          //       onTap: () {
          //         Get.toNamed(
          //           AppRoutes.applicationinformation,
          //           arguments: {
          //             'jobId': job.jobPostId,
          //             'selectedTab': 0,
          //             'planName': controller.planName.value,
          //           },
          //         );
          //       },
          //     );
          //   },
          //   separatorBuilder: (context, index) =>
          //   const SizedBox(height: 20),
          // ),
        );
      },
    );
  }
}
