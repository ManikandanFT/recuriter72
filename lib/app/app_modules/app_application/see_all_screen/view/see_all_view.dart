
/// AFTER ADDING PAGINATION

import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class SeeAllView extends GetView<SeeAllController> {
  const SeeAllView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SeeAllController>(
      builder: (seeAllController) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: AppCustomAppbarWidget(
            title: AppStrings.activeJobPost,
            showBackButton: true,
            onBackTap: () => Get.back(),
          ),
          body: seeAllController.isInitialLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
            children: [
              const SizedBox(height: 10),

              AppCustomSearchbarWidget(
                textController:
                seeAllController.searchTextController,
                focusNode: seeAllController.searchFocusNode,
                capitalization: TextCapitalization.words,
                inputFormatters: [AutoCapWordsFormatter()],
                readOnly: false,
                onTap: () =>
                    FocusScope.of(context).unfocus(),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: seeAllController.filteredList.isEmpty
                    ? const Center(
                  child: AppCustomTextWidget(
                    text: AppStrings.noActiveJobPostsFound,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.heading,
                  ),
                )
                    : ListView.separated(
                  controller:
                  seeAllController.scrollController,
                  physics:
                  const BouncingScrollPhysics(),
                  itemCount:
                  seeAllController.filteredList.length +
                      (seeAllController
                          .isPaginationLoading
                          ? 1
                          : 0),
                  separatorBuilder: (_, __) =>
                  const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    if (index ==
                        seeAllController
                            .filteredList.length) {
                      return const Padding(
                        padding:
                        EdgeInsets.symmetric(
                            vertical: 20),
                        child: Center(
                          child:
                          CircularProgressIndicator(),
                        ),
                      );
                    }

                    final job = seeAllController
                        .filteredList[index];

                    return AppCustomSchoolCardWidget(
                      imageUrl: job.schoolImage,
                      schoolName: job.schoolName,
                      totalApplications:
                      job.totalApplications,
                      inProgressCount:
                      job.inProgressApplications,
                      date: job.postedDate,
                      role: job.jobRole,
                      onTap: () {
                        Get.toNamed(
                          AppRoutes.jobDetailClosed,
                          arguments: {
                            'jobId': job.jobPostId
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}







// import 'package:flutter/material.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
//
//
// class SeeAllView extends GetView<SeeAllController> {
//   const SeeAllView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder(
//       init: SeeAllController(),
//       builder: (seeAllController) {
//         return Scaffold(
//           backgroundColor: AppColors.backgroundColor,
//           appBar: AppCustomAppbarWidget(
//             title: AppStrings.activeJobPost,
//             showBackButton: true,
//             onBackTap: () => Get.back(),
//           ),
//           body: Obx(() {
//             if (seeAllController.isLoading.value) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             return Column(
//               children: [
//                 const SizedBox(height: 10),
//                 // 🔍 Search bar always visible
//                 AppCustomSearchbarWidget(
//                   textController: seeAllController.searchTextController,
//                   focusNode: seeAllController.searchFocusNode,
//                   capitalization: TextCapitalization.words,
//                   inputFormatters: [
//                     AutoCapWordsFormatter(),
//                   ],
//                   readOnly: false,
//                   onTap: () => FocusScope.of(context).unfocus(),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // 🧩 Either job list or "No Data" message
//                 Expanded(
//                   child: seeAllController.filteredList.isEmpty
//                       ? const Center(
//                     child: AppCustomTextWidget(
//                       text: AppStrings.noActiveJobPostsFound,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.heading,
//                     ),
//
//                   )
//                       : ListView.separated(
//                     physics: const BouncingScrollPhysics(),
//                     itemCount: seeAllController.filteredList.length,
//                     separatorBuilder: (context, index) =>
//                     const SizedBox(height: 15),
//                     itemBuilder: (context, index) {
//                       final job = seeAllController.filteredList[index];
//                       return AppCustomSchoolCardWidget(
//                         imageUrl: job.schoolImage,
//                         schoolName: job.schoolName,
//                         totalApplications: job.totalApplications,
//                         inProgressCount: job.inProgressApplications,
//                         date: job.postedDate,
//                         role: job.jobRole,
//                         onTap: () {
//                           Get.toNamed(
//                             AppRoutes.jobDetailClosed,
//                             arguments: {'jobId': job.jobPostId},
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             );
//           }),
//         );
//       },
//     );
//   }
// }