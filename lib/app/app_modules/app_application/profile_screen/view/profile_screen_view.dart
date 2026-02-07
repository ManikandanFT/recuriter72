
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../app_exports/app_exports.dart';
// import '../../../../app_widgets/app_custom_subscription_widget/app_custom_subscription_card.dart';
// import '../controller/profile_screen_controller.dart';
//
// class ProfileScreenView extends GetView<ProfileScreenController> {
//   const ProfileScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<ProfileScreenController>(
//       init: ProfileScreenController(),
//       builder: (controller) {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         return Scaffold(
//           backgroundColor: AppColors.lightBackgroundColor,
//           appBar: AppCustomAppbarWidget(title: AppStrings.settings),
//           body: SafeArea(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Container(
//                 // ⭐ FIX: Ensures scroll on all screen sizes
//                 constraints: BoxConstraints(
//                   minHeight: MediaQuery.of(context).size.height,
//                 ),
//
//                 padding: const EdgeInsets.only(bottom: 30),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 10),
//
//                     /// Profile Image
//                     Center(
//                       child: Obx(
//                             () => CircleAvatar(
//                           radius: 50,
//                           backgroundColor: Colors.grey.shade200,
//                           backgroundImage: controller.profileImage.value.isNotEmpty
//                               ? NetworkImage(controller.profileImage.value)
//                               : null,
//                           child: controller.profileImage.value.isEmpty
//                               ? Icon(
//                             Icons.school,
//                             size: 50,
//                             color: Colors.grey.shade600,
//                           )
//                               : null,
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     /// Profile Name
//                     Center(
//                       child: Obx(
//                             () => AppCustomTextWidget(
//                           text: controller.profileName.value.isNotEmpty
//                               ? controller.profileName.value
//                               : "",
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           maxLines: 2,
//                           textAlign: TextAlign.center,
//                           color: AppColors.black,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//
//                     /// View Profile Button
//                     GestureDetector(
//                       onTap: controller.viewProfileTapAction,
//                       child: Center(
//                         child: AppCustomTextWidget(
//                           text: AppStrings.viewProfile,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: AppColors.text,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//
//                     Divider(
//                       indent: 15,
//                       endIndent: 15,
//                       color: Colors.grey.withOpacity(0.3),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     /// General Section
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                       child: AppCustomTextWidget(
//                         text: AppStrings.general,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: AppColors.text,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//
//                     /// Subscription Card
//                     AppCustomSubscriptionCard(controller: controller),
//
//                     const SizedBox(height: 10),
//
//                     /// General List
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                       child: Column(
//                         children: List.generate(
//                           controller.generalList.length,
//                               (index) {
//                             return Padding(
//                               padding: const EdgeInsets.only(bottom: 15),
//                               child: GestureDetector(
//                                 onTap: () =>
//                                     controller.generalTapAction(index: index),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     AppCustomTextWidget(
//                                       text: controller.generalList[index],
//                                       fontSize: 17,
//                                       fontWeight: FontWeight.w500,
//                                       color: AppColors.black,
//                                     ),
//                                     const Icon(
//                                       Icons.chevron_right,
//                                       color: Colors.grey,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     /// About Section
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                       child: AppCustomTextWidget(
//                         text: AppStrings.about,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: AppColors.text,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//
//                     /// About list
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                       child: Column(
//                         children: List.generate(
//                           controller.aboutList.length,
//                               (index) {
//                             return Padding(
//                               padding: const EdgeInsets.only(bottom: 15),
//                               child: GestureDetector(
//                                 onTap: () =>
//                                     controller.aboutTapAction(index: index),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     AppCustomTextWidget(
//                                       text: controller.aboutList[index],
//                                       fontSize: 17,
//                                       fontWeight: FontWeight.w500,
//                                       color: AppColors.black,
//                                     ),
//                                     const Icon(
//                                       Icons.chevron_right,
//                                       color: Colors.grey,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }



//===================FINAL WORKING CODE ================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_subscription_widget/app_custom_subscription_card.dart';
import '../controller/profile_screen_controller.dart';

class ProfileScreenView extends GetView<ProfileScreenController> {
  const ProfileScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileScreenController>(
      init: ProfileScreenController(),
      builder: (controller) {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Scaffold(
          backgroundColor: AppColors.lightBackgroundColor,
          appBar: AppCustomAppbarWidget(title: AppStrings.settings),
          body: SafeArea(
            child:
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Container(
                // ⭐ FIX: Ensures scroll on all screen sizes
                constraints: BoxConstraints(
                  minHeight: MediaQuery
                      .of(context)
                      .size
                      .height,
                ),

                padding: const EdgeInsets.only(bottom: 30),

                // child: Padding(
                //   padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    /// Profile Image
                    Center(
                      child: Obx(
                            () =>
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.grey.shade200,
                              backgroundImage:
                              controller.profileImage.value.isNotEmpty
                                  ? NetworkImage(controller.profileImage.value)
                                  : null,
                              child: controller.profileImage.value.isEmpty
                                  ? Icon(
                                Icons.school,
                                size: 50,
                                color: Colors.grey.shade600,
                              )
                                  : null,
                            ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// Profile Name
                    Center(
                      child: Obx(
                            () =>
                            AppCustomTextWidget(
                              text: controller.profileName.value.isNotEmpty
                                  ? controller.profileName.value
                                  : "",
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              color: AppColors.black,
                            ),
                      ),
                    ),
                    const SizedBox(height: 5),

                    /// View Profile Button
                    GestureDetector(
                      onTap: controller.viewProfileTapAction,
                      child: Center(
                        child: AppCustomTextWidget(
                          text: AppStrings.viewProfile,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Divider(
                      indent: 15,
                      endIndent: 15,
                      color: Colors.grey.withOpacity(0.3),
                    ),
                    const SizedBox(height: 10),

                    /// General Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: AppCustomTextWidget(
                        text: AppStrings.general,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// ✅ SUBSCRIPTION ALWAYS SHOW - SEPARATE HANDLE
                    AppCustomSubscriptionCard(controller: controller),

                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 3),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       AppCustomTextWidget(
                    //         text: AppStrings.subscription,
                    //         fontSize: 17,
                    //         fontWeight: FontWeight.w500,
                    //         color: AppColors.black,
                    //       ),
                    //
                    //       GestureDetector(
                    //         onTap: () {
                    //           controller.onSubscriptionTap();   // Screen move here
                    //         },
                    //         child: const Icon(Icons.chevron_right, color: Colors.grey),
                    //       ),
                    //     ],
                    //   ),
                    // ),


                    const SizedBox(height: 10),

                    /// ✅ GENERAL LIST ITEMS (SUBSCRIPTION REMOVED)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Column(
                        children: List.generate(controller.generalList.length, (
                            index,) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () =>
                                  controller.generalTapAction(index: index),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  AppCustomTextWidget(
                                    text: controller.generalList[index],
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black,
                                  ),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// About Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: AppCustomTextWidget(
                        text: AppStrings.about,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Column(
                        children: List.generate(controller.aboutList.length, (
                            index,) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () =>
                                  controller.aboutTapAction(index: index),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  AppCustomTextWidget(
                                    text: controller.aboutList[index],
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.black,
                                  ),
                                  const Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                    GestureDetector(
                      onTap: controller.deactivateAccountDialog,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10),
                        child: AppCustomTextWidget(
                          text: "Deactivate Account",
                          color: AppColors.red,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
//
//
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import '../../../../app_exports/app_exports.dart';
// // import '../controller/profile_screen_controller.dart';
// //
// // class ProfileScreenView extends GetView<ProfileScreenController> {
// //   const ProfileScreenView({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     // ✅ After
// //     final screenHeight = screenUtil.height(context: context);
// //     final screenWidth = screenUtil.width(context: context);
// //
// //     // final screenHeight = MediaQuery.of(context).size.height;
// //     //final screenWidth = MediaQuery.of(context).size.width;
// //
// //
// //
// //     return GetBuilder(
// //         init: ProfileScreenController(),
// //         builder: (profileScreenController) {
// //           return Scaffold(
// //             backgroundColor: AppColors.lightBackgroundColor,
// //             appBar: AppCustomAppbarWidget(title: AppStrings.settings),
// //             body: SafeArea(
// //               child: Padding(
// //                 padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.037),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     // ✅ Use Spacer for flexible spacing
// //                     Spacer(flex: 1),
// //
// //                     /// Profile Image
// //                     Center(
// //                       child: Obx(() =>
// //                           CircleAvatar(
// //                             radius: screenWidth * 0.12, // Slightly smaller
// //                             backgroundColor: Colors.grey.shade200,
// //                             backgroundImage: (controller.profileImage.value.isNotEmpty)
// //                                 ? NetworkImage(controller.profileImage.value)
// //                                 : AssetImage(AppImages.schoolImage)
// //                             as ImageProvider,
// //                           ),
// //                       ),
// //                     ),
// //                     Spacer(flex: 1),
// //
// //                     /// Profile Name
// //                     Center(
// //                       child: Obx(() => AppCustomTextWidget(
// //                         text: controller.profileName.value.isNotEmpty
// //                             ? controller.profileName.value
// //                             : "CK School of Progressive\nEducation",
// //                         fontSize: screenWidth * 0.043,
// //                         fontWeight: FontWeight.w600,
// //                         maxLines: 2,
// //                         textAlign: TextAlign.center,
// //                         color: AppColors.black,
// //                       )),
// //                     ),
// //                     SizedBox(height: screenHeight * 0.005),
// //
// //                     /// View Profile Button
// //                     GestureDetector(
// //                       onTap: controller.viewProfileTapAction,
// //                       child: Center(
// //                         child: AppCustomTextWidget(
// //                           text: AppStrings.viewProfile,
// //                           fontSize: screenWidth * 0.035,
// //                           fontWeight: FontWeight.w500,
// //                           color: AppColors.text,
// //                         ),
// //                       ),
// //                     ),
// //
// //                     Spacer(flex: 1),
// //                     Divider(
// //                       indent: 15,
// //                       endIndent: 15,
// //                       color: Colors.grey.withOpacity(0.3),
// //                     ),
// //                     Spacer(flex: 1),
// //
// //                     /// General Section
// //                     AppCustomTextWidget(
// //                       text: AppStrings.general,
// //                       fontSize: screenWidth * 0.04,
// //                       fontWeight: FontWeight.w500,
// //                       color: AppColors.text,
// //                     ),
// //                     SizedBox(height: screenHeight * 0.01),
// //
// //                     /// General List - Takes remaining space
// //                     Flexible(
// //                       flex: 3,
// //                       child: ListView.builder(
// //                         physics: const NeverScrollableScrollPhysics(), // ✅ No scroll
// //                         shrinkWrap: true,
// //                         itemCount: controller.generalList.length,
// //                         itemBuilder: (context, index) {
// //                           return Padding(
// //                             padding: EdgeInsets.only(bottom: screenHeight * 0.015),
// //                             child: GestureDetector(
// //                               onTap: () => controller.generalTapAction(index: index),
// //                               child: Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   AppCustomTextWidget(
// //                                     text: controller.generalList[index],
// //                                     fontSize: screenWidth * 0.042,
// //                                     fontWeight: FontWeight.w500,
// //                                     color: AppColors.black,
// //                                   ),
// //                                   Icon(Icons.chevron_right,
// //                                     color: Colors.grey,
// //                                     size: screenWidth * 0.055,
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           );
// //                         },
// //                       ),
// //                     ),
// //
// //                     Spacer(flex: 1),
// //
// //                     /// About Section
// //                     AppCustomTextWidget(
// //                       text: AppStrings.about,
// //                       fontSize: screenWidth * 0.04,
// //                       fontWeight: FontWeight.w500,
// //                       color: AppColors.text,
// //                     ),
// //                     SizedBox(height: screenHeight * 0.01),
// //
// //                     /// About List - Takes remaining space
// //                     Flexible(
// //                       flex: 3,
// //                       child: ListView.builder(
// //                         physics: const NeverScrollableScrollPhysics(), // ✅ No scroll
// //                         shrinkWrap: true,
// //                         itemCount: controller.aboutList.length,
// //                         itemBuilder: (context, index) {
// //                           return Padding(
// //                             padding: EdgeInsets.only(bottom: screenHeight * 0.015),
// //                             child: GestureDetector(
// //                               onTap: () => controller.aboutTapAction(index: index),
// //                               child: Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   AppCustomTextWidget(
// //                                     text: controller.aboutList[index],
// //                                     fontSize: screenWidth * 0.042,
// //                                     fontWeight: FontWeight.w500,
// //                                     color: AppColors.black,
// //                                   ),
// //                                   Icon(Icons.chevron_right,
// //                                     color: Colors.grey,
// //                                     size: screenWidth * 0.055,
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           );
// //                         },
// //                       ),
// //                     ),
// //
// //                     Spacer(flex: 2), // ✅ Extra space at bottom for FAB
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           );
// //         }
// //     );
// //   }
// // }
// //
// //
//
