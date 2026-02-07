

///after adding pagination.
///
import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/search_job_post_screen/controller/search_job_controller.dart';
import '../../../../app_exports/app_exports.dart';


class SearchJobView extends GetView<SearchJobController> {
  const SearchJobView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SearchJobController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: AppCustomAppbarWidget(
            title: AppStrings.searchJobPost,
            showBackButton: true,
            onBackTap: () => Get.back(),
          ),
          body: controller.isInitialLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
            children: [
              AppCustomSearchbarWidget(
                textController: controller.searchTextController,
                focusNode: controller.searchFocusNode,
                capitalization: TextCapitalization.words,
                inputFormatters: [AutoCapWordsFormatter()],
                readOnly: false,
                onTap: () =>
                    FocusScope.of(context).unfocus(),
              ),
              const SizedBox(height: 20),

              Expanded(
                child: controller.filteredList.isEmpty
                    ? const Center(
                  child: AppCustomTextWidget(
                    text: AppStrings.nojobsfound,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.heading,
                  ),
                )
                    : ListView.separated(
                  controller: controller.scrollController,
                  physics:
                  const BouncingScrollPhysics(),
                  itemCount:
                  controller.filteredList.length +
                      (controller.isPaginationLoading
                          ? 1
                          : 0),
                  separatorBuilder: (_, __) =>
                  const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    if (index ==
                        controller.filteredList.length) {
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

                    final job =
                    controller.filteredList[index];

                    return AppCustomSchoolCardWidget(
                      imageUrl:
                      job.schoolImage ?? '',
                      schoolName:
                      job.schoolName ?? '',
                      totalApplications:
                      job.totalApplications ?? 0,
                      inProgressCount:
                      job.inProgressApplications ??
                          0,
                      date: job.postedDate ?? '',
                      role: job.jobRole ?? '',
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
// import 'package:talent_force_recruiter/app/app_modules/app_application/search_job_post_screen/controller/search_job_controller.dart';
// import '../../../../app_exports/app_exports.dart';
//
// class SearchJobView extends GetView<SearchJobController> {
//   const SearchJobView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder(
//       init: SearchJobController(),
//       builder: (searchJobController) {
//         return Scaffold(
//           backgroundColor: AppColors.backgroundColor,
//           appBar: AppCustomAppbarWidget(
//             title: AppStrings.searchJobPost,
//             showBackButton: true,
//             onBackTap: () => Get.back(),
//           ),
//           body: Obx(() {
//             if (searchJobController.isLoading.value) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             return Column(
//               children: [
//                 // 🔍 Search bar always visible
//                 AppCustomSearchbarWidget(
//                   textController: searchJobController.searchTextController,
//                   focusNode: searchJobController.searchFocusNode,
//                   capitalization: TextCapitalization.words,
//                   inputFormatters: [
//                     AutoCapWordsFormatter(),
//                   ],
//                   readOnly: false,
//                   onTap: () => FocusScope.of(context).unfocus(),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // 🧩 Job List or No Data Message
//                 Expanded(
//                   child: searchJobController.filteredList.isEmpty
//                       ? const Center(
//                     child: AppCustomTextWidget(
//                       text: AppStrings.nojobsfound,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.heading,
//                     ),
//                   )
//                       : ListView.separated(
//                     physics: const BouncingScrollPhysics(),
//                     itemCount: searchJobController.filteredList.length,
//                     itemBuilder: (context, index) {
//                       final job = searchJobController.filteredList[index];
//                       return AppCustomSchoolCardWidget(
//                         imageUrl: job.schoolImage ?? '',
//                         schoolName: job.schoolName ?? '',
//                         totalApplications: job.totalApplications ?? 0,
//                         inProgressCount:
//                         job.inProgressApplications ?? 0,
//                         date: job.postedDate ?? '',
//                         role: job.jobRole ?? '',
//                         onTap: () {
//                           Get.toNamed(
//                             AppRoutes.jobDetailClosed,
//                             arguments: {'jobId': job.jobPostId},
//                           );
//                         },
//
//                       );
//                     },
//                     separatorBuilder: (context, index) =>
//                     const SizedBox(height: 15),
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