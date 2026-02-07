///AFTER ADDED PAGINATION


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../controller/posts_screen_controller.dart';

class PostsScreenView extends GetView<PostsScreenController> {
  PostsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PostsScreenController>(
      init: PostsScreenController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: SafeArea(
            child: SingleChildScrollView(
              controller: controller.scrollController, ///pagination
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  AppCustomSearchbarWidget(
                    textController: controller.searchController,
                    focusNode: controller.searchFocusNode,
                    hintText: AppStrings.search,
                    capitalization: TextCapitalization.words,
                    inputFormatters: [
                      AutoCapWordsFormatter(),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: AppCustomTextWidget(
                      text: AppStrings.managepost,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.heading,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTabButtons(controller),
                  const SizedBox(height: 20),
                  _buildPostsList(controller),

                  /// 🔥 PAGINATION LOADER (BOTTOM)
                  Obx(() {
                    if (controller.isPaginationLoading.value) {
                      print("⏳ UI → Showing pagination loader");
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return const SizedBox.shrink();
                  }),

                  const SizedBox(height: 30),

                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabButtons(PostsScreenController controller) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Row(
          children: [
            _buildTabButton(
              label: AppStrings.active,
              isSelected: controller.selectedTab.value == 0,
              onTap: () => controller.changeTab(0),
            ),
            const SizedBox(width: 10),
            _buildTabButton(
              label: AppStrings.expired,
              isSelected: controller.selectedTab.value == 1,
              onTap: () => controller.changeTab(1),
            ),
            const SizedBox(width: 10),
            _buildTabButton(
              label: AppStrings.closed,
              isSelected: controller.selectedTab.value == 2,
              onTap: () => controller.changeTab(2),
            ),
          ],
        ),
      );
    });
  }


  Widget _buildTabButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.lightBackgroundColor,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: AppCustomTextWidget(
          text: label,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: isSelected ? AppColors.whiteColor : AppColors.text,
        ),
      ),
    );
  }
  Widget _buildPostsList(PostsScreenController controller) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Padding(
          padding: const EdgeInsets.only(top: 250),
          child: const Center(child: CircularProgressIndicator()),
        );
      } else if (controller.errorMessage.value == 'server_issue') {
        return Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Center(
            child: Image.asset(
              AppImages.serverIssueImagePNG,
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),
          ),
        );
      } else if (controller.filteredPosts.isEmpty) {
        // USER IS SEARCHING → SHOW ONLY MESSAGE
        if (controller.isSearching) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60),
            child: Center(
              child: AppCustomTextWidget(
                text: controller.noDataMessage,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
            ),
          );
        }

        // NOT SEARCHING → SHOW IMAGE + MESSAGE
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AppImages.activeNoJob,
                width: MediaQuery.of(Get.context!).size.width * 0.5,
                fit: BoxFit.contain,
              ),
            ],
          ),
        );
      }
      else {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.filteredPosts.length,
          separatorBuilder: (context, index) => const SizedBox(height: 15),
          itemBuilder: (context, index) {
            final post = controller.filteredPosts[index];
            return GestureDetector(
              onTap: () => controller.navigateToJobDetail(post),
              child: AppCustomSchoolCardWidget(
                imageUrl: post.schoolImage.isNotEmpty
                    ? post.schoolImage
                    : 'https://via.placeholder.com/150',
                schoolName: post.schoolName,
                totalApplications: controller.selectedTab.value == 0
                    ? post.totalApplications ?? 0
                    : null,
                inProgressCount: controller.selectedTab.value == 0
                    ? post.inProgressApplications ?? 0
                    : null,
                date: post.postedDate,
                role: post.jobRole,
              ),
            );
          },
        );
      }
    });
  }
}




// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../app_exports/app_exports.dart';
// import '../controller/posts_screen_controller.dart';
//
// class PostsScreenView extends GetView<PostsScreenController> {
//   PostsScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<PostsScreenController>(
//       init: PostsScreenController(),
//       builder: (controller) {
//         return Scaffold(
//           backgroundColor: AppColors.backgroundColor,
//           body: SafeArea(
//             child: SingleChildScrollView(
//
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 10),
//                   AppCustomSearchbarWidget(
//                     textController: controller.searchController,
//                     focusNode: controller.searchFocusNode,
//                     hintText: AppStrings.search,
//                     capitalization: TextCapitalization.words,
//                     inputFormatters: [
//                       AutoCapWordsFormatter(),
//                     ],
//                   ),
//                   const SizedBox(height: 15),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.managepost,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.heading,
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildTabButtons(controller),
//                   const SizedBox(height: 20),
//                   _buildPostsList(controller),
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildTabButtons(PostsScreenController controller) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 15),
//       child: Row(
//         children: [
//           _buildTabButton(
//             label: AppStrings.active,
//             isSelected: controller.selectedTab.value == 0,
//             onTap: () => controller.changeTab(0),
//           ),
//           const SizedBox(width: 10),
//           _buildTabButton(
//             label: AppStrings.expired,
//             isSelected: controller.selectedTab.value == 1,
//             onTap: () => controller.changeTab(1),
//           ),
//           const SizedBox(width: 10),
//           _buildTabButton(
//             label: AppStrings.closed,
//             isSelected: controller.selectedTab.value == 2,
//             onTap: () => controller.changeTab(2),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTabButton({
//     required String label,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? AppColors.primary : AppColors.lightBackgroundColor,
//           borderRadius: BorderRadius.circular(25),
//           border: Border.all(
//             color: isSelected ? AppColors.primary : AppColors.border,
//           ),
//         ),
//         child: AppCustomTextWidget(
//           text: label,
//           fontSize: 14,
//           fontWeight: FontWeight.w600,
//           color: isSelected ? AppColors.whiteColor : AppColors.text,
//         ),
//       ),
//     );
//   }
//   Widget _buildPostsList(PostsScreenController controller) {
//     return Obx(() {
//      // if (controller.isLoading) {
//         if (controller.isLoading) {
//         return Padding(
//           padding: const EdgeInsets.only(top: 250),
//           child: const Center(child: CircularProgressIndicator()),
//         );
//       } else if (controller.errorMessage.value == 'server_issue') {
//         return Padding(
//           padding: const EdgeInsets.only(top: 50),
//           child: Center(
//             child: Image.asset(
//               AppImages.serverIssueImagePNG,
//               width: 250,
//               height: 250,
//               fit: BoxFit.contain,
//             ),
//           ),
//         );
//       } else if (controller.filteredPosts.isEmpty) {
//         // USER IS SEARCHING → SHOW ONLY MESSAGE
//         if (controller.isSearching) {
//           return Container(
//             width: double.infinity,
//             padding: const EdgeInsets.only(top: 60),
//             child: Center(
//               child: AppCustomTextWidget(
//                 text: controller.noDataMessage,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.text,
//               ),
//             ),
//           );
//         }
//
//         // NOT SEARCHING → SHOW IMAGE + MESSAGE
//         return Container(
//           width: double.infinity,
//           padding: const EdgeInsets.only(top: 60),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset(
//                 AppImages.noDataImage,
//                 width: MediaQuery.of(Get.context!).size.width * 0.5,
//                 fit: BoxFit.contain,
//               ),
//             ],
//           ),
//         );
//       }
//       else {
//         return ListView.separated(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: controller.filteredPosts.length,
//           separatorBuilder: (context, index) => const SizedBox(height: 15),
//           itemBuilder: (context, index) {
//             final post = controller.filteredPosts[index];
//             return GestureDetector(
//               onTap: () => controller.navigateToJobDetail(post),
//               child: AppCustomSchoolCardWidget(
//                 imageUrl: post.schoolImage.isNotEmpty
//                     ? post.schoolImage
//                     : 'https://via.placeholder.com/150',
//                 schoolName: post.schoolName,
//                 totalApplications: controller.selectedTab.value == 0
//                     ? post.totalApplications ?? 0
//                     : null,
//                 inProgressCount: controller.selectedTab.value == 0
//                     ? post.inProgressApplications ?? 0
//                     : null,
//                 date: post.postedDate,
//                 role: post.jobRole,
//               ),
//             );
//           },
//         );
//       }
//     });
//   }
//
//
//
// }
//


