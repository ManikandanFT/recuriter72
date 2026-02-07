import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/home_screen/controller/home_screen_controller.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
import 'package:talent_force_recruiter/app/app_widgets/app_banner_slider_widget/banner_slider_widget.dart';
import '../../../../app_exports/app_exports.dart';
import '../../admin_subscription_plan/admin_subscription_plan_model.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {


    return GetBuilder<HomeScreenController>(
   //   init: HomeScreenController(),
      builder: (homeScreenController) {
        String _getShortSchoolName(String fullName) {
          final words = fullName.split(' ');
          if (words.length <= 2) {
            return fullName;
          } else {
            return "${words[0]} ${words[1]}...";
          }
        }

        String _getShortAddress(String fullName) {
          final words = fullName.split(' ');
          if (words.length <= 5) {
            return fullName;
          } else {
            return "${words[0]} ${words[1]} ${words[2]} ${words[3]} ${words[4]}...";
          }
        }

        return Scaffold(
          // floatingActionButton:  FloatingActionButton(
          //   onPressed: () {
          //     Get.find<HomeScreenController>().testShowTermsPopup();
          //   },
          //   child: Icon(Icons.article),
          // ),
          resizeToAvoidBottomInset: false,
          backgroundColor: AppColors.backgroundColor,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.backgroundColor,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.offAllNamed(
                        AppRoutes.dashBoardScreen,
                        arguments: {'selectedTab': 3},
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            AppCustomTextWidget(
                              text: AppStrings.hi,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              color: AppColors.darkGreyColor,
                            ),
                            const SizedBox(width: 4),
                            AppCustomTextWidget(
                              text: _getShortSchoolName(controller.schoolName),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkGreyColor,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),

                            const SizedBox(width: 14),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // planBadge(controller.recruiterPlan),
                                if (controller.recruiterPlan != null)
                                  planBadgeById(controller.recruiterPlan!)
                                else
                                  const SizedBox()

                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Image.asset(
                              AppIcons.locationIcon,
                              height: 18,
                              width: 18,
                            ),
                            const SizedBox(width: 2),
                            AppCustomTextWidget(
                              text: _getShortAddress(controller.schoolAddress),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // GestureDetector(
                  //   onTap: () {
                  //     Get.toNamed(AppRoutes.notificationScreen);
                  //   },
                  //   child: Padding(
                  //     padding: const EdgeInsets.only(top: 2.0),
                  //     child: Image.asset(
                  //       AppIcons.bookMarkIcon,
                  //       height: 40,
                  //       width: 40,
                  //     ),
                  //   ),
                  // ),
                  GestureDetector(
                    onTap: () {
                      // Optional: clear dot when user opens notification screen
                      controller.hasNewNotifications.value = false;
                      controller.unreadNotificationCount.value = 0;

                      Get.toNamed(AppRoutes.notificationScreen);
                    },
                    child: Obx(
                          () => Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Image.asset(
                            AppIcons.bookMarkIcon,
                            height: 40,
                            width: 40,
                          ),

                          /// 🔴 Notification dot
                          if (controller.hasNewNotifications.value)
                            Positioned(
                              top: 8,
                              right: 10,
                              child: Container(
                                height: 10,
                                width: 10,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),

          body: controller.isInitialLoading
              ?  Center(
            child: CircularProgressIndicator(
              color: AppColors.green,
              strokeWidth: 3,
              backgroundColor: Colors.white,
            ),
          )
              : RefreshIndicator(
            color: AppColors.green,
            onRefresh: homeScreenController.refreshHomeScreen, // <-- Important!
            child:
            CustomScrollView(
              controller: homeScreenController.scrollController,
              //physics: const AlwaysScrollableScrollPhysics(),
               physics: const BouncingScrollPhysics(),
              slivers: [

                /// 🔹 HEADER + SEARCH + GRID + TITLE
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      /// 🔍 Search bar
                      AppCustomSearchbarWidget(
                        textController:
                        homeScreenController.searchTextController,
                        focusNode: homeScreenController.searchFocusNode,
                        capitalization: TextCapitalization.words,
                        inputFormatters: [
                          AutoCapWordsFormatter(),
                        ],
                        readOnly: true,
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          Get.toNamed(
                            AppRoutes.searchJobScreen,
                            arguments: {'fromSeeAll': true},
                          );
                        },
                      ),

                      const SizedBox(height: 16),

                      /// 🎯 Banner Slider
                      const BannerSliderWidget(
                        height: 200,
                        borderRadius: 12,
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        enableAutoScroll: true,
                      ),

                      const SizedBox(height: 20),

                      /// 🔹 Grid
                      GridView.builder(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 16),
                        physics: const NeverScrollableScrollPhysics(),
                        //physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: 6,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemBuilder: (context, index) {
                          return Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.primary,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  homeScreenController.carList[index]
                                  ['number'] ??
                                      " - ",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.whiteColor,
                                    fontFamily: AppFonts.montserrat,
                                  ),
                                ),
                                AppCustomTextWidget(
                                  text:
                                  homeScreenController.carList[index]
                                  ['values'] ??
                                      " - ",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.whiteColor,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      /// 🔹 Active Job Post Row
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 18.0),
                            child: AppCustomTextWidget(
                              text: AppStrings.activeJobPost,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: AppColors.darkGreyColor,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                AppRoutes.seeAllScreen,
                                arguments: {'fromSeeAll': true},
                              );
                            },
                            child: Padding(
                              padding:
                              const EdgeInsets.only(right: 18.0),
                              child: AppCustomTextWidget(
                                text: AppStrings.seeAll,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.text,
                                //decorationThickness: 2,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),
                    ],
                  ),
                ),


                if (homeScreenController.isLoading)
                  const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 50),
                        child: CircularProgressIndicator(
                          color: AppColors.green,
                          strokeWidth: 3,
                        ),
                      ),
                    ),
                  )
                else
                  if (homeScreenController.errorMessage ==
                      'server_issue')
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 50),
                        child: Center(
                          child: Image.asset(
                            AppImages.serverIssueImagePNG,
                            width: 250,
                            height: 250,
                          ),
                        ),
                      ),
                    )
                  else
                    if (homeScreenController.errorMessage == 'no_data')
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: MediaQuery
                              .of(context)
                              .size
                              .height * 0.3,
                          child: Center(
                            child: Image.asset(
                              AppImages.activeNoJob,
                              width:
                              MediaQuery
                                  .of(context)
                                  .size
                                  .width * 0.6,
                            ),
                          ),
                        ),
                      )
                    else
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                              (context, index) {
                            final job =
                            homeScreenController.jobPosts[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20.0),
                              child: AppCustomSchoolCardWidget(
                                imageUrl: job.schoolImage.isNotEmpty
                                    ? job.schoolImage
                                    : AppImages.hireEzeeProfileimage,
                                schoolName: job.schoolName,
                                totalApplications: job.totalApplications,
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
                                onApplicantsTap: () {
                                  Get.toNamed(
                                    AppRoutes.applicationinformation,
                                    arguments: {
                                      'jobId': job.jobPostId,
                                      'selectedTab': 0,
                                      'planId': controller.recruiterPlanId,
                                    },
                                  );
                                },

                              ),
                            );
                          },
                          childCount: homeScreenController.jobPosts.length,
                        ),
                      ),
                // const SliverToBoxAdapter(
                //   child: SizedBox(height: 50),
                // ),
                SliverToBoxAdapter(
                  child: homeScreenController.isPaginationLoading
                      ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 3,
                      ),
                    ),
                  )
                      : const SizedBox(),
                ),

                SliverToBoxAdapter(
                  child:const SizedBox(height: 100,),
                ),

              ],

            ),
          ),
        );

      },
    );
  }


  // Widget planBadge(String plan) {
  //   switch (plan.toLowerCase()) {
  //     case "enterprise":
  //       return _badge(
  //         bgColor: const Color.fromRGBO(178, 20, 233, 0.1), // rgba background
  //         text: "Enterprise",
  //         textColor: const Color(0xFF980FED), // text color
  //         icon: Image.asset(
  //           "assets/icons/EnterpriseDimond.png", // 12x12 icon
  //           width: 12,
  //           height: 12,
  //         ),
  //         height: 24, // badge height
  //        // padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 4),
  //         borderColor: const Color(0xFF980FED), // outline matches text color
  //       );
  //
  //     case "pro":
  //       return _badge(
  //         bgColor: const Color(0xFFFFF1DE),
  //         text: "Pro",
  //         textColor: const Color(0xFFFEA229),
  //         icon: Image.asset(
  //           "assets/icons/Crown_GIF_icon.gif",
  //           width: 24,
  //           height: 16,
  //         ),
  //         height: 26,
  //         borderColor: const Color(0xFFFEA229),
  //       );
  //
  //     case "Freeee":
  //       return _badge(
  //         bgColor: const Color(0xFFD9D9D9),
  //         textColor: Colors.black,
  //         text: "Freeee",
  //         icon: Image.asset(AppIcons.freeIcon, width: 20, height: 10),
  //         height: 20,
  //       );
  //
  //     default:
  //       return const SizedBox();
  //   }
  // }

  Widget planBadgeById(AdminSubscriptionPlan plan) {
    switch (plan.id) {
      case 2: // FREE
        return _badge(
          bgColor: const Color(0xFFD9D9D9),
          text: plan.name, // 🔥 backend name
          textColor: Colors.black,
          icon: Image.asset(
            AppIcons.freeIcon,
            width: 20,
            height: 10,
          ),
          height: 20,
        );

      case 3: // PRO
        return _badge(
          bgColor: const Color(0xFFFFF1DE),
          text: plan.name,
          textColor: const Color(0xFFFEA229),
          icon: Image.asset(
            "assets/icons/Crown_GIF_icon.gif",
            width: 24,
            height: 16,
          ),
          height: 26,
          borderColor: const Color(0xFFFEA229),
        );

      case 4: // ENTERPRISE
        return _badge(
          bgColor: const Color.fromRGBO(178, 20, 233, 0.1),
          text: plan.name,
          textColor: const Color(0xFF980FED),
          icon: Image.asset(
            "assets/icons/EnterpriseDimond.png",
            width: 12,
            height: 12,
          ),
          height: 24,
          borderColor: const Color(0xFF980FED),
        );

    // 🆕 any unknown plan id
      default:
        return _defaultPlanBadge(plan.name);
    }
  }


  Widget _defaultPlanBadge(String planName) {
    return _badge(
      bgColor: const Color(0xFFEAEAEA),
      text: planName,
      textColor: Colors.black87,
      icon: const Icon(
        Icons.star_border,
        size: 14,
        color: Colors.black54,
      ),
      height: 22,
      borderColor: Colors.black26,
    );
  }




  Widget _badge({
    required Color bgColor,
    required String text,
    required Color textColor,
    required Widget icon,
    required double height,
    EdgeInsets? padding,
    Color? borderColor,
  }) {
    return Container(
      height: height,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(5),
        border: borderColor != null
            ? Border.all(color: borderColor, width: 0.5) // border added
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: "Urbanist",
              fontWeight: FontWeight.w400,
              fontSize: 12,
              letterSpacing: 0.2,
              height: 1.0,
              color: textColor,
            ),
          ),
          const SizedBox(width: 5),
          icon,
        ],
      ),
    );
  }


  // Widget planBadge(String plan) {
  //   switch (plan.toLowerCase()) {
  //
  //     case "pro":
  //       return _badge(
  //         bgColor: const Color(0xFFFFF1DE),
  //         text: "Pro",
  //         textColor: const Color(0xFFFEA229),
  //         icon: Image.asset("assets/icons/Crown_GIF_icon.gif",
  //             width: 24, height: 16),
  //         // padding: const EdgeInsets.symmetric(horizontal: 15),
  //         height: 26,
  //         borderColor: const Color(0xFFFEA229),
  //       );
  //
  //     case "free":
  //       return _badge(
  //         bgColor: const Color(0xFFD9D9D9),
  //         text: "Free",
  //         textColor: Colors.black,
  //         icon: Image.asset(AppIcons.freeIcon, width: 20, height: 10),
  //         // padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
  //         height: 20,
  //       );
  //
  //     case "enterprise":
  //       return _badge(
  //         bgColor: const Color(0xFFFFF1DE),
  //         text: "Enterprise",
  //         textColor: const Color(0xFFFEA229),
  //         icon: Image.asset("assets/icons/Crown_GIF_icon.gif",
  //             width: 24, height: 16),
  //         // padding: const EdgeInsets.symmetric(horizontal: 15),
  //         height: 26,
  //         borderColor: const Color(0xFFFEA229),
  //       );
  //
  //     default:
  //       return const SizedBox();
  //   }
  // }
  //
  // Widget _badge({
  //   required Color bgColor,
  //   required String text,
  //   required Color textColor,
  //   required Widget icon,
  //   // required EdgeInsets padding,
  //   required double height,
  //   Color? borderColor,
  // }) {
  //   return Container(
  //     height: height,
  //     padding:  EdgeInsets.only(left: 10,right: 3),
  //     decoration: BoxDecoration(
  //       color: bgColor,
  //       borderRadius: BorderRadius.circular(5),
  //       border: borderColor != null
  //           ? Border.all(color: borderColor, width: 0.5)
  //           : null,
  //     ),
  //     child: Row(
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         Text(
  //           text,
  //           style: TextStyle(
  //             fontFamily: "Urbanist",
  //             fontWeight: FontWeight.w400,
  //             fontSize: 12,
  //             letterSpacing: 0.2,
  //             height: 1.0,
  //             color: textColor,
  //           ),
  //         ),
  //         icon,
  //       ],
  //     ),
  //   );



}