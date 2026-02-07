import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/dashboard/controller/dashboard_controller.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/view/profile_screen_view.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
import '../../../../app_exports/app_exports.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      init: DashboardController(),
      builder: (dashboardController) {
        return PopScope(
          canPop: true,
          onPopInvoked: (didPop) {
            if (dashboardController.selectedIndex.value != 0) {
              dashboardController.changeTab(index: 0);
              return; // just return void
            }
            SystemNavigator.pop(); // exit app
          },
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            extendBody: true, //FIX
            backgroundColor: AppColors.backgroundColor,
            body: Stack(
              children: [
                // Main content
                TabBarView(
                  controller: dashboardController.tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                     HomeScreenView(),
                    const ApplicantsScreenView(),
                    PostsScreenView(),
                    const ProfileScreenView(),
                  ],
                ),

                // Bottom Navigation Bar
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child:
                  SafeArea( // FIX
                  top: false, // FIX
                    child:
                  Material(
                    elevation: 20,
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.border.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Left items
                          Expanded(
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                              children: [
                                dashboardController.appNavigationItem(
                                  icon: AppIcons.homeIcon,
                                  label: AppStrings.home,
                                  index: 0,
                                ),
                                dashboardController.appNavigationItem(
                                  icon: AppIcons.applicantIcon,
                                  label: AppStrings.applicants,
                                  index: 1,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 60), // space for center icon
                          // Right items
                          Expanded(
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                              children: [
                                dashboardController.appNavigationItem(
                                  icon: AppIcons.postsIcon,
                                  label: AppStrings.posts,
                                  index: 2,
                                ),
                                dashboardController.appNavigationItem(
                                  icon: AppIcons.profileIcon,
                                  label: AppStrings.profile,
                                  index: 3,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ),

                ),

                // Floating Add Icon issue fix
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 30, // responsive
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.postjob),

                  child: Container(
                    height: MediaQuery.of(context).size.width * 0.14, // responsive
                    width: MediaQuery.of(context).size.width * 0.14,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        AppIcons.addIcon,
                        height: MediaQuery.of(context).size.width * 0.07,
                        width: MediaQuery.of(context).size.width * 0.07,
                      ),
                    ),
                  ),
                ),
              ),
            )

                // Floating Add Icon
            // Positioned(
            //       bottom: 30, // adjust height above bar
            //       left: 0,
            //       right: 0,
            //       child: Center(
            //         child: GestureDetector(
            //           // onTap: () => debugPrint("Center Add Clicked"),
            //            onTap: () =>  Get.toNamed(
            //                AppRoutes.postjob,
            //            ),
            //
            //           child: Container(
            //             height: 60,
            //             width: 60,
            //             decoration: BoxDecoration(
            //               color: AppColors.primary,
            //               shape: BoxShape.circle,
            //             ),
            //             child: Center(
            //               child: Image.asset(
            //                 AppIcons.addIcon,
            //                 height: 28,
            //                 width: 28,
            //               ),
            //             ),
            //           ),
            //         ),
            //       ),
            //     ),

              ],
            ),
          ),
        );
      },
    );
  }
}



// class DashboardView extends GetView<DashboardController> {
//   const DashboardView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<DashboardController>(
//       init: DashboardController(),
//       builder: (dashboardController) {
//         return PopScope(
//           canPop: true,
//           onPopInvoked: (didPop) {
//             if (dashboardController.selectedIndex.value != 0) {
//               dashboardController.changeTab(index: 0);
//               return; // just return void
//             }
//             SystemNavigator.pop(); // exit app
//           },
//           child: Scaffold(
//             resizeToAvoidBottomInset: false,
//
//             backgroundColor: AppColors.backgroundColor,
//             body: Stack(
//               children: [
//                 // Main content
//                 TabBarView(
//                   controller: dashboardController.tabController,
//                   physics: const NeverScrollableScrollPhysics(),
//                   children: [
//                     HomeScreenView(),
//                     const ApplicantsScreenView(),
//                     PostsScreenView(),
//                     const ProfileScreenView(),
//                   ],
//                 ),
//
//                 // Bottom Navigation Bar
//                 Positioned(
//                   bottom: 0,
//                   left: 0,
//                   right: 0,
//                   child: SizedBox(
//                     height: 65, // painter + bar height
//                     child: Stack(
//                       children: [
//                         CustomPaint(
//                           size: Size(MediaQuery.of(context).size.width, 80),
//                           painter: BNBCustomPainter(),
//                         ),
//
//                         // Navigation Icons
//                         Center(
//                           child: SizedBox(
//                             height: 80,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceAround,
//                               children: [
//                                 dashboardController.appNavigationItem(
//                                   icon: AppIcons.homeIcon,
//                                   label: AppStrings.home,
//
//                                   index: 0,
//                                 ),
//                                 dashboardController.appNavigationItem(
//                                   icon: AppIcons.applicantIcon,
//                                   label: AppStrings.applicants,
//                                   index: 1,
//                                 ),
//
//                                 SizedBox(width: 60), // space for floating button
//
//                                 dashboardController.appNavigationItem(
//                                   icon: AppIcons.postsIcon,
//                                   label: AppStrings.posts,
//                                   index: 2,
//                                 ),
//                                 dashboardController.appNavigationItem(
//                                   icon: AppIcons.profileIcon,
//                                   label: AppStrings.profile,
//                                   index: 3,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//
//                 // Floating Add Icon
//                 Positioned(
//                   bottom: 25,
//                   left: 0,
//                   right: 0,
//                   child: GestureDetector(
//                     onTap: () => Get.toNamed(AppRoutes.postjob),
//                     child: Container(
//                       height: 65,
//                       width: 65,
//                       decoration: BoxDecoration(
//                         color: AppColors.primary,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Center(
//                         child: Image.asset(
//                           AppIcons.addIcon,
//                           height: 30,
//                           width: 30,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
//
// class BNBCustomPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint paint = Paint()
//       ..color = AppColors.whiteColor
//       ..style = PaintingStyle.fill;
//
//     Path path = Path();
//
//     // Starting left
//     // path.moveTo(0, 20);
//
//     // Left curve up
//     path.quadraticBezierTo(size.width * 0.40, 0, size.width * 0.35, 0);
//
//     // Left to center dip
//     path.quadraticBezierTo(
//         size.width * 0.40, 0, size.width * 0.40, 20);
//
//     // Perfect center dip for circle
//     path.arcToPoint(
//       Offset(size.width * 0.60, 0),
//       radius: const Radius.circular(30),
//       clockwise: false,
//     );
//
//     // Right to flat
//     path.quadraticBezierTo(
//         size.width * 0.60, 0, size.width * 0.65, 0);
//
//     // Right curve down
//     path.quadraticBezierTo(size.width * 0.80, 0, size.width, 0);
//
//     // Bottom
//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//     path.close();
//
//     // Shadow
//     canvas.drawShadow(path, Colors.black.withOpacity(0.08), 8, true);
//
//     // Main Draw
//     canvas.drawPath(path, paint);
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

