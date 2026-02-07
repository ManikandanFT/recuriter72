import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
import '../../../../app_repositories/model/applicant_model.dart';
import '../../../../app_widgets/app_custom_premiumPlan_dailog_widget/app_custom_premiumPlan_widget.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../admin_subscription_plan/admin_sub_controller.dart';
import '../../subscription/subscription_plans/controller/subscription_plans_controller.dart';

class ApplicantInformationview extends GetView<ApplicantInformationController> {
  const ApplicantInformationview({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.lightBackgroundColor,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.applicantinformation,
        showBackButton: true,
        actionWidget: GestureDetector(
            onTap: () {
              if (!controller.canUseAI()) {
                showSimpleConfirmDialog(
                  context: Get.context!,
                  title: "Unlock AI Recommendations",
                  boldMessage: "Get the most suitable candidates for your job post instantly!",
                  lightMessage: "This feature is available only with the Premium Plan.",
                  okText: AppStrings.viewPlans,
                  cancelText: AppStrings.maybeLater,
                  onOk: () {
                    // Navigate to pricing
                    // Get.toNamed(AppRoutes.pricingPlanScreen);
                  },
                );
                return;
              }

              Get.toNamed(
                AppRoutes.recommendationScreen,
                arguments: {
                  'jobId': controller.jobId,
                },
              );



            },
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Stack(
                alignment: Alignment.topRight,
                clipBehavior: Clip.none,
                children: [
                  Image.asset(
                    AppIcons.aiGifIcon,
                    color: AppColors.black,
                    height: 38,
                    width: 38,
                  ),
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Image.asset(
                      AppIcons.aiGif,
                      height: 25,
                      width: 25,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            )
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCustomSearchbarWidget(
              textController: controller.searchController,
              focusNode: controller.searchFocusNode,
              capitalization: TextCapitalization.words,
              inputFormatters: [
                AutoCapWordsFormatter(),
              ],

              hintText: AppStrings.search,
            ),
            const SizedBox(height: 20),

            // Tab Bar
            _buildTabBar(),
            const SizedBox(height: 10),

            // Content
            Obx(() => _buildCurrentTabContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Obx(() => Row(
        children: [
          const SizedBox(width: 16),
          _buildTabButton(
            label: AppStrings.all,
            index: 0,
          ),
          const SizedBox(width: 10),
          _buildTabButton(
            label: AppStrings.demovideo,
            index: 1,
          ),
          const SizedBox(width: 10),
          _buildTabButton(
            label: AppStrings.interview,
            index: 2,
          ),
          const SizedBox(width: 10),
          _buildTabButton(
            label: AppStrings.selected,
            index: 3,
          ),
          const SizedBox(width: 10),
          _buildTabButton(
            label: AppStrings.notselected,
            index: 4,
          ),
          const SizedBox(width: 16),
        ],
      )),
    );
  }

  Widget _buildTabButton({
    required String label,
    required int index,
  }) {
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: controller.selectedTab.value == index
              ? AppColors.primary
              : AppColors.lightBackgroundColor,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: controller.selectedTab.value == index
                ? AppColors.primary
                : AppColors.border,
          ),
        ),
        child: AppCustomTextWidget(
          text: label,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: controller.selectedTab.value == index
              ? AppColors.whiteColor
              : AppColors.text,
        ),
      ),
    );
  }
  //
  // Widget _buildCurrentTabContent() {
  //   return switch (controller.selectedTab.value) {
  //     0 => _buildApplicantListforall(controller.allList, _onAllApplicantTap),
  //     1 => _buildApplicantList(controller.demoList, _onDemoVideoTap),
  //     2 => _buildApplicantList(controller.interviewList, _onInterviewTap),
  //     3 => _buildApplicantList(controller.selectedList, _onSelectedTap),
  //     4 => _buildApplicantList(controller.notSelectedList, _onNotSelectedTap),
  //     _ => _buildApplicantList(controller.allList, _onAllApplicantTap),
  //   };
  // }
  //

  Widget _buildCurrentTabContent() {
    final adminPlansCtrl = Get.find<adminSubscriptionPlansController>();
    final currentPlan = adminPlansCtrl.getPlanById(controller.activePlanId ?? 0);

    debugPrint("🌟 ACTIVE PLAN ID: ${controller.activePlanId}");
    debugPrint("🌟 ACTIVE PLAN NAME: ${currentPlan?.name}");
    debugPrint("🌟 APPLICANT VIEWS LIMIT: ${currentPlan?.limits?.applicantViews}");

    // applicant_views null check
    final hasApplicantLimit = currentPlan?.limits?.applicantViews != null;

    return switch (controller.selectedTab.value) {
      0 => hasApplicantLimit
          ?_buildApplicantListforall(controller.filteredList, _onAllApplicantTap)
          : _buildApplicantList(controller.filteredList, _onAllApplicantTap),
      1 => _buildApplicantList(controller.filteredList, _onDemoVideoTap),
      2 => _buildApplicantList(controller.filteredList, _onInterviewTap),
      3 => _buildApplicantList(controller.filteredList, _onSelectedTap),
      4 => _buildApplicantList(controller.filteredList, _onNotSelectedTap),
      _ => _buildApplicantList(controller.filteredList, _onAllApplicantTap),
    };
  }


   // Widget _buildCurrentTabContent() {
   //
   //   // final adminPlansCtrl = Get.find<adminSubscriptionPlansController>();
   //   // final planvalue = adminPlansCtrl.getPlanById(controller.activePlanId!);
   //
   //   final plan = controller.activePlan.value.toLowerCase();
   //    return switch (controller.selectedTab.value) {
   //      0 => plan == "enterprise"
   //          ? _buildApplicantList(controller.filteredList, _onAllApplicantTap)
   //          : _buildApplicantListforall(controller.filteredList, _onAllApplicantTap),
   //      // 0 => _buildApplicantListforall(controller.filteredList, _onAllApplicantTap),
   //      1 => _buildApplicantList(controller.filteredList, _onDemoVideoTap),
   //      2 => _buildApplicantList(controller.filteredList, _onInterviewTap),
   //      3 => _buildApplicantList(controller.filteredList, _onSelectedTap),
   //      4 => _buildApplicantList(controller.filteredList, _onNotSelectedTap),
   //      _ => _buildApplicantList(controller.filteredList, _onAllApplicantTap),
   //    };
   //  }



  void _onAllApplicantTap(ApplicantModel item) async {

    final adminPlansCtrl = Get.find<adminSubscriptionPlansController>();
    final plan = adminPlansCtrl.getPlanById(controller.activePlanId!);

    final limit = plan?.limits.applicantViews ?? 0;
    final planName = plan?.name; // ✅ backend only

    if (!controller.canViewApplicant(item)) {

      showSimpleConfirmDialog(
        context: Get.context!,
        title: "Profile limit reached",
        icon: Image.asset(
          "assets/images/lock_image.jpeg",
          height: 24,
          width: 24,
        ),
        boldMessage: planName != null
            ? "You can view first $limit applicant profiles with the $planName."
            : "You have reached your applicant view limit.",
        lightMessage:
        "Upgrade your plan to unlock unlimited profile views and advanced filters.",
        okText: AppStrings.viewPlans,
        cancelText: AppStrings.maybeLater,
        onOk: () {
          // Get.toNamed(AppRoutes.pricingPlanScreen);
        },
      );
      return;
    }

    await controller.checkApplicantViewCount(
      controller.jobId,
      item.profile?.profile?.id ?? 0,
    );

    controller.refreshCurrentTab();

    Get.toNamed(
      AppRoutes.allApplicantsDetail,
      arguments: {
        'candidate': item,
        'jobId': controller.jobId,
        'planId': controller.activePlanId,
        'sourceTab': controller.selectedTab.value,
      },
    );
  }


  // void _onAllApplicantTap(ApplicantModel item) async {
  //   final plan = controller.activePlan.value.toLowerCase();
  //
  //   // final adminPlansCtrl = Get.find<adminSubscriptionPlansController>();
  //   // final plan = adminPlansCtrl.getPlanById(activePlanId!);
  //   // final maxViews = plan?.limits.applicantViews;
  //   // final planName = plan?.name ?? "Unknown";
  //
  //   // Check if user can view
  //   if (!controller.canViewApplicant(item)) {
  //     if (plan == "free") {
  //       // ⭐ FREE PLAN dialog FIRST
  //       showSimpleConfirmDialog(
  //         context: Get.context!,
  //         title: "Profile limit reached",
  //         icon: Image.asset("assets/images/lock_image.jpeg", height: 24, width: 24),
  //         boldMessage: "You can view first 10 applicant profiles with the Free Plan.",
  //         lightMessage: "Upgrade your plan to unlock unlimited profile views and advanced filters.",
  //         okText: AppStrings.viewPlans,
  //         cancelText: AppStrings.maybeLater,
  //         onOk: () {},
  //       );
  //     }
  //     else if (plan == "pro") {
  //       // ⭐ PRO PLAN dialog SECOND
  //       final sc = Get.put(SubscriptionController());
  //       showSimpleConfirmDialog(
  //         context: Get.context!,
  //         title: "Limit Reached",
  //         boldMessage: "You can view 30 applicant profiles with Pro Plan.",
  //         lightMessage: "Upgrade your plan to unlock unlimited profile views and advanced filters.",
  //         okText: AppStrings.viewPlans,
  //         cancelText: AppStrings.maybeLater,
  //         onOk: () {},
  //       );
  //     }
  //     return;
  //   }
  //
  //   // if (!controller.canViewApplicant(item)) {
  //   //
  //   //   showSimpleConfirmDialog(
  //   //     context: Get.context!,
  //   //     title: "Profile limit reached",
  //   //     icon: Image.asset("assets/images/lock_image.jpeg", height: 24, width: 24),
  //   //     boldMessage: "You can view first 10 applicant profiles with the Free Plan.",
  //   //     lightMessage: "Upgrade your plan to unlock unlimited profile views and advanced filters.",
  //   //     okText: AppStrings.viewPlans,
  //   //     cancelText: AppStrings.maybeLater,
  //   //     onOk: () {
  //   //       // Get.toNamed(AppRoutes.pricingPlanScreen);
  //   //     },
  //   //   );
  //   //
  //   //   showSimpleConfirmDialog(
  //   //     context: Get.context!,
  //   //     title: "Limit Reached",
  //   //     boldMessage: "You can view 30 applicant profiles with Pro Plan.",
  //   //     lightMessage: "Upgrade your plan to unlock unlimited profile views and advanced filters.",
  //   //     okText: AppStrings.viewPlans,
  //   //     cancelText: AppStrings.maybeLater,
  //   //     onOk: () {
  //   //       // Navigate to pricing screen
  //   //       // Get.toNamed(AppRoutes.pricingPlanScreen);
  //   //     },
  //   //   );
  //   //   return;
  //   // }
  //
  //   // Call backend to increment view count if not already viewed
  //   await controller.checkApplicantViewCount(
  //     controller.jobId,
  //     item.profile?.profile?.id ?? 0,
  //   );
  //
  //   controller.refreshCurrentTab();
  //
  //   // Open detail screen
  //   Get.toNamed(
  //     AppRoutes.allApplicantsDetail,
  //     arguments: {
  //       'candidate': item,
  //       'jobId': controller.jobId,
  //       'activePlan': controller.activePlan.value,
  //       'sourceTab': controller.selectedTab.value,
  //     },
  //   );
  // }


  // void _onAllApplicantTap(ApplicantModel item) async  {
  //   // if (!controller.canViewApplicant()) {
  //   //   showStyledErrorSnackBar(
  //   //       controller.limitWarningMessage.value.isNotEmpty
  //   //           ? controller.limitWarningMessage.value
  //   //           : "Upgrade your plan to continue viewing applicant profiles"
  //   //   );
  //   //   return;
  //   // }
  //
  //   await controller.checkApplicantViewCount(
  //     controller.jobId,
  //     item.profile?.profile?.id ?? 0,
  //   );
  //
  //   Get.toNamed(
  //     AppRoutes.allApplicantsDetail,
  //     arguments: {
  //       'candidate': item,
  //       'jobId': controller.jobId,
  //       'activePlan': controller.activePlan.value,
  //       'sourceTab': controller.selectedTab.value,
  //     },
  //   );
  //
  // }

  void _onDemoVideoTap(ApplicantModel item) {
    final demoClass = item.demoClass;

    debugPrint("🟢 Demo Class Data:");
    debugPrint("Class Title: ${demoClass?.classTitle}");
    debugPrint("Video URL: ${demoClass?.demoVideo?.url}");
    debugPrint("Video Name: ${demoClass?.demoVideo?.name}");
    debugPrint("Video Size: ${demoClass?.demoVideo?.size}");

    Get.toNamed(
      AppRoutes.demoVideoScreen,
      arguments: {
        'candidate': item,
        'jobId': controller.jobId,
        'demo_class': item.demoClass,
        'planId': controller.activePlanId,
        'sourceTab': controller.selectedTab.value,
      },
    );
  }

  void _onInterviewTap(ApplicantModel item) {
    Get.toNamed(
      AppRoutes.interviewDetail,
      arguments: {
        'candidate': item,
        'jobId': controller.jobId,
        'planId': controller.activePlanId,
        'sourceTab': controller.selectedTab.value,
      },
    );
  }

  void _onSelectedTap(ApplicantModel item) {
    Get.toNamed(
      AppRoutes.selectedDetail,
      arguments: {
        'candidate': item,
        'jobId': controller.jobId,
        'planId': controller.activePlanId,
        'sourceTab': controller.selectedTab.value,
      },
    );
  }

  void _onNotSelectedTap(ApplicantModel item) {
    Get.toNamed(
      AppRoutes.notSelectedDetail,
      arguments: {
        'candidate': item,
        'jobId': controller.jobId,
        'planId': controller.activePlanId,
        'sourceTab': controller.selectedTab.value,
      },
    );
  }


  Widget _buildApplicantListforall(
      List<ApplicantModel> data,
      Function(ApplicantModel item) onTap,
      ) {
    return Obx(() {
      // 🔄 Initial loading
      if (controller.isLoading.value && data.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.only(top: 250),
            child: CircularProgressIndicator(),
          ),
        );
      }

      // 📭 Empty State
      if (data.isEmpty) {
        final bool isSearching =
            controller.searchController.text.trim().isNotEmpty;

        return Padding(
          padding: const EdgeInsets.only(top: 100),
          child: SizedBox(
            height: 200,
            child: Center(
              child: isSearching
                  ? const Text(
                "No applicants found",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              )
                  : Image.asset(
                AppImages.applicantNoJob,
                width: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),
        );
      }

      // 📃 List with pagination
      return ListView.separated(
        controller: controller.scrollController, // ✅ pagination
        physics: const AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: data.length + 1, // ⭐ extra for bottom loader
        itemBuilder: (_, index) {

          // ⏳ Bottom loader
          if (index == data.length) {
            return Obx(() => controller.isMoreLoading.value
                ? const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
                : const SizedBox());
          }

          final item = data[index];
          final bool isViewed =
              item.profile?.profile?.isViewed ?? false;

          return GestureDetector(
            onTap: () => onTap(item),
            child: Container(
              margin:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
              padding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 14),

              decoration: BoxDecoration(
                color: isViewed ? Colors.white : const Color(0xFFD4FFE6),
                borderRadius: BorderRadius.circular(15),

                // 🟢 Green border only if NOT viewed
                border: Border.all(
                  color: isViewed
                      ? Colors.transparent
                      : AppColors.green,
                  width: isViewed ? 0 : 0.5,
                ),

                // 💫 Soft shadow
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  )
                ],
              ),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 👤 Profile Image
                  ClipOval(
                    child: Image.network(
                      item.profile?.profile?.profileImg ?? "",
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Image.asset(
                          AppImages.hireEzeeProfileimage,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 16),

                  // 🧾 Name + City
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppCustomTextWidget(
                          text: item.profile?.profile?.name ?? "-",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                        const SizedBox(height: 4),
                        AppCustomTextWidget(
                          text: item.profile?.address?.city ?? "-",
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),

                  // ➡ Arrow
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: Colors.black45,
                  ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 0),
      );
    });
  }

  Widget _buildApplicantList(
      List<ApplicantModel> data,
      Function(ApplicantModel item) onTap,
      ) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.only(top: 250),
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (data.isEmpty) {
        // Detect Search Active
        final isSearching = controller.searchController.text.trim().isNotEmpty;

        // Tab-wise message
        final tabMessage = {
          0: "No applicants found",
          1: "No demo request applicants found",
          2: "No interview applicants found",
          3: "No selected applicants found",
          4: "No rejected applicants found",
        }[controller.selectedTab.value] ?? "No applicants found";

        return Padding(
          padding: const EdgeInsets.only(top: 80),
          child: SizedBox(
            height: 200,
            child: Center(
              child: isSearching
                  ? Text(
                tabMessage,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ) : Center(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),  // 👉 rounded corners
                    child: Image.asset(
                      AppImages.applicantNoJob,
                      width: 200,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              )


            ),
          ),
        );
      }


      // if (data.isEmpty) {
      //   return Padding(
      //     padding: const EdgeInsets.only(top: 50),
      //     child: SizedBox(
      //       height: 300,
      //       child: Center(
      //         child: Image.asset(
      //           AppImages.noDataImage,
      //           width: 200,
      //           fit: BoxFit.contain,
      //         ),
      //       ),
      //     ),
      //   );
      // }

      return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: data.length,
        itemBuilder: (_, index) {
          final item = data[index];
          return GestureDetector(
            onTap: () => onTap(item),
            child: AppCustomApplicantCardWidget(
              name: item.profile?.profile?.name ?? "-",
              address: item.profile?.address?.city ?? "-",
              imageUrl: item.profile?.profile?.profileImg ?? "",
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 0),
      );
    });
  }
}