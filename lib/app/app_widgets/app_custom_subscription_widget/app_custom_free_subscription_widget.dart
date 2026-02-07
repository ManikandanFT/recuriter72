//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
// import '../../app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';
// import '../../app_utils/app_colors/app_colors.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import '../../app_utils/app_icons/app_icons.dart';
//
//
//
// class AppCustomFreeSubscriptionWidget extends StatefulWidget {
//   const AppCustomFreeSubscriptionWidget({super.key});
//
//   @override
//   State<AppCustomFreeSubscriptionWidget> createState() => _AppCustomFreeSubscriptionWidgetState();
// }
//
// class _AppCustomFreeSubscriptionWidgetState extends State<AppCustomFreeSubscriptionWidget> {
//   bool isEnterprise = false;
//
//   List<String> _getFeatureList() {
//     final controller = Get.find<SubscriptionController>();
//
//     if (controller.plans.isEmpty) {
//       debugPrint("⚠️ plans list is EMPTY.");
//       return [];
//     }
//
//     final freePlan = controller.plans.firstWhereOrNull(
//           (p) => p.name.toLowerCase() == "free",
//     );
//
//     if (freePlan == null) {
//       debugPrint("❌ FREE plan NOT FOUND in API response!");
//       return [];
//     }
//
//     debugPrint("✅ FREE PLAN FOUND: ${freePlan.content}");
//
//     return freePlan.content;
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//
//     return Dialog(
//       backgroundColor: Colors.transparent, // allow gradient to show
//       insetPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               Colors.greenAccent.shade100, // subtle top-left color
//               AppColors.background,         // main dialog background
//             ],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             stops: [0, 0.15],               // only top-left blends
//           ),
//           borderRadius: BorderRadius.circular(22),
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(22),
//           child: ConstrainedBox(
//             constraints: BoxConstraints(
//               maxHeight: screenHeight * 0.85,
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // ------------------ Top Row close icon ------------------
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         // ------------------ Title ------------------
//                   AppCustomTextWidget(
//                             text: AppStrings.free,
//                             fontSize: 20,fontWeight: FontWeight.w600,
//                         color: AppColors.darkGreyColor,
//                         overflow: TextOverflow.visible,
//                             textAlign: TextAlign.center
//                           ),
//                         Image.asset(
//                            AppIcons.freeIcon,               //notification icon
//                           height: 30,
//                           width: 30,
//                         ),
//                         Spacer(),
//
//                         GestureDetector(
//                     onTap: () => Get.back(),
//                     child: const Icon(Icons.close, size: 22, color: AppColors.darkGreyColor),
//                   ),
//                   ],
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     child:AppCustomTextWidget(
//                       text: AppStrings.freeUpgradeToUnlockMoreDes,
//                       fontSize: 14,fontWeight: FontWeight.w400,
//                       color: AppColors.darkGreyColor,
//                       overflow: TextOverflow.visible,
//
//                     ),
//                   ),
//                   SizedBox(height: 10),
//
//                   //free button
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 15),
//                     child: LayoutBuilder(builder: (context, constraints) {
//
//                       return Container(
//                         height: 42,
//
//                         width: 150,
//                         decoration: BoxDecoration(
//                           color: AppColors.backgroundColor,
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border.all(
//                             color: Colors.greenAccent.shade100,
//                             width: 1.5
//                           )
//                         ),
//
//
//                         child: Center(
//                           child: AppCustomTextWidget(
//                             text: AppStrings.free,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.black,
//                           ),
//                         )
//                         );
//                     }
//                     )
//                     ),
//                   SizedBox(height: 10),
//
//                   Text(
//                  AppStrings.freeUpgradeToUnlockMore,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 18,fontWeight: FontWeight.w600,
//                       color: AppColors.darkGreyColor,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//
//                   Obx(() {
//                     final features = _getFeatureList();
//
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: features.map((e) => _benefitItem(e)).toList(),
//                       ),
//                     );
//                   }),
//
//
//                   // ------------------ Feature List ------------------
//                   // Padding(
//                   //   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   //   child: Column(
//                   //     crossAxisAlignment: CrossAxisAlignment.start,
//                   //     children: _getFeatureList().map((e) => _benefitItem(e)).toList(),
//                   //   ),
//                   // ),
//
//                   const SizedBox(height: 10),
//
//                   // ------------------ Price ------------------
//
//                   Text(
//                        "₹0",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 40,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.black,
//                           fontFamily: AppFonts.montserrat,
//
//                         ),
//                       ),
//                   const SizedBox(height: 5),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//                     child: AppCustomElevatedButtonWidget(
//                       buttonName: AppStrings.getStarted,
//                       onPressed: () {
//
//                         Get.back();
//                       },
//                     ),
//                   ),
//
//                   // Padding(
//                   //   padding: const EdgeInsets.all(20),
//                   //   child: SizedBox(
//                   //     height: 44,     // set button height
//                   //     width: double.infinity, // set full-width (or any width)
//                   //     child: OutlinedButton(
//                   //       onPressed: () {
//                   //         Get.back();
//                   //       },
//                   //       style: OutlinedButton.styleFrom(
//                   //         side: BorderSide(
//                   //           color: Colors.grey, // outline color
//                   //           width: 0.5,                     // outline thickness
//                   //         ),
//                   //         shape: RoundedRectangleBorder(
//                   //           borderRadius: BorderRadius.circular(35), // optional
//                   //         ),
//                   //         backgroundColor: AppColors.background, // optional
//                   //       ),
//                   //       child: Text(
//                   //         AppStrings.getStarted,
//                   //         style: TextStyle(
//                   //           color: AppColors.darkGreyColor,
//                   //           fontWeight: FontWeight.w600,
//                   //           fontFamily: AppFonts.urbanist,
//                   //           fontSize: 16,
//                   //         ),
//                   //       ),
//                   //     ),
//                   //   ),
//                   // ),
//
//
//
//                   GestureDetector(
//                     onTap: () {
//                       Get.put(SubscriptionController());  // <-- ADD THIS
//                       Get.dialog(SubscriptionDialog(), barrierDismissible: true);
//                     },
//                     child: const AppCustomTextWidget(
//                       text: AppStrings.viewPlans,
//                       fontSize: 14,
//                       color: AppColors.primary,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//
//                   Container(height: 1, width: 80, color: AppColors.primary),
//                   const SizedBox(height: 15),
//
//                   // ------------------ Terms and Privacy ------------------
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Get.toNamed(AppRoutes.termsAndConditionsScreen);
//                             },
//                             child: const AppCustomTextWidget(
//                               text: AppStrings.termsOfService,
//                               fontSize: 12,
//                               color: Colors.grey,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                           const SizedBox(height: 0),
//                           Container(height: 1, width: 100, color: Colors.grey),
//                         ],
//                       ),
//                       const Text("  ·  ", style: TextStyle(color: Colors.grey)),
//                       Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Get.toNamed(AppRoutes.privacyPolicyScreen);
//                             },
//                             child: const AppCustomTextWidget(
//                               text: AppStrings.privacyPolicy,
//                               fontSize: 12,
//                               color: Colors.grey,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                           const SizedBox(height: 0),
//                           Container(height: 1, width: 85, color: Colors.grey),
//                         ],
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 15),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _benefitItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Icon(Icons.check, color: AppColors.primary, size: 15),
//           const SizedBox(width: 8),
//           Expanded(
//             child: AppCustomTextWidget(
//               text: text,
//               fontSize: 14,
//               fontWeight: FontWeight.w400,
//               color: Colors.black87,
//               overflow: TextOverflow.visible,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // List<String> _getFeatureList() {
//   //
//   //     return [
//   //       AppStrings.job1PostPerMonth,
//   //       AppStrings.viewUpto10ApplicantsPerMonth,
//   //       AppStrings.requestDemoVideo,
//   //       AppStrings.scheduleInterviews,
//   //       AppStrings.sendOfferLetters,
//   //
//   //     ];
//   //   }
//   }
//



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';
import '../../app_modules/app_application/subscription/subscription_plans/view/subscription_plans_view.dart';
import '../../app_modules/app_application/admin_subscription_plan/admin_sub_controller.dart';
import '../../app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../app_utils/app_icons/app_icons.dart';

class AppCustomFreeSubscriptionWidget extends StatefulWidget {
  const AppCustomFreeSubscriptionWidget({super.key});

  @override
  State<AppCustomFreeSubscriptionWidget> createState() => _AppCustomFreeSubscriptionWidgetState();
}

class _AppCustomFreeSubscriptionWidgetState extends State<AppCustomFreeSubscriptionWidget> {
  late adminSubscriptionPlansController adminController;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeController();
  }

  Future<void> _initializeController() async {
    try {
      adminController = Get.find<adminSubscriptionPlansController>();

      // If plans not loaded yet, fetch them
      if (!adminController.isLoaded) {
        await adminController.fetchAdminPlans();
      }

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint("❌ Error initializing admin controller: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  // Get Free plan (id = 2) from admin API
  Map<String, dynamic>? getFreePlanData() {
    // Get Free plan directly by ID
    final freePlan = adminController.getPlanById(2);

    if (freePlan == null) {
      debugPrint("❌ FREE plan (id=2) NOT FOUND in admin API!");
      return null;
    }

    debugPrint("✅ FREE PLAN FOUND: ${freePlan.name}");

    return {
      'name': freePlan.name,
      'price': freePlan.price,
      'content': freePlan.content,
      'timespan': freePlan.timespan,
    };
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    // Show loading state
    if (isLoading) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final freePlanData = getFreePlanData();

    // Show error if Free plan not found
    if (freePlanData == null) {
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 48, color: Colors.red),
              SizedBox(height: 16),
              Text(
                "Free plan not available",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Get.back(),
                child: Text("Close"),
              ),
            ],
          ),
        ),
      );
    }

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.greenAccent.shade100,
              AppColors.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, 0.15],
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: screenHeight * 0.85,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ------------------ Top Row with Title & Close ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        AppCustomTextWidget(
                          text: freePlanData['name'], // Dynamic from API
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkGreyColor,
                          overflow: TextOverflow.visible,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(width: 8),
                        Image.asset(
                          AppIcons.freeIcon,
                          height: 30,
                          width: 30,
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.close, size: 22, color: AppColors.darkGreyColor),
                        ),
                      ],
                    ),
                  ),

                  // ------------------ Description ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: AppCustomTextWidget(
                      text: AppStrings.freeUpgradeToUnlockMoreDes,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkGreyColor,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  SizedBox(height: 10),

                  // ------------------ Free Badge ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Container(
                      height: 42,
                      width: 150,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.greenAccent.shade100,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: AppCustomTextWidget(
                          text: freePlanData['name'], // Dynamic
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  // ------------------ Subtitle ------------------
                  Text(
                    AppStrings.freeUpgradeToUnlockMore,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGreyColor,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // ------------------ Feature List (Dynamic) ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: (freePlanData['content'] as List<String>)
                          .map((feature) => _benefitItem(feature))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ------------------ Price (Dynamic) ------------------
                  Text(
                    "₹${freePlanData['price']}", // Dynamic price
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                      fontFamily: AppFonts.montserrat,
                    ),
                  ),
                  const SizedBox(height: 5),

                  // ------------------ Get Started Button ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    child: AppCustomElevatedButtonWidget(
                      buttonName: AppStrings.getStarted,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ),

                  // ------------------ View Plans Link ------------------
                  GestureDetector(
                    onTap: () {
                      Get.put(SubscriptionController());
                      Get.dialog(SubscriptionDialog(), barrierDismissible: true);
                    },
                    child: const AppCustomTextWidget(
                      text: AppStrings.viewPlans,
                      fontSize: 14,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(height: 1, width: 80, color: AppColors.primary),
                  const SizedBox(height: 15),

                  // ------------------ Terms and Privacy ------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.termsAndConditionsScreen);
                            },
                            child: const AppCustomTextWidget(
                              text: AppStrings.termsOfService,
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 0),
                          Container(height: 1, width: 100, color: Colors.grey),
                        ],
                      ),
                      const Text("  ·  ", style: TextStyle(color: Colors.grey)),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.privacyPolicyScreen);
                            },
                            child: const AppCustomTextWidget(
                              text: AppStrings.privacyPolicy,
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 0),
                          Container(height: 1, width: 85, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _benefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check, color: AppColors.primary, size: 15),
          const SizedBox(width: 8),
          Expanded(
            child: AppCustomTextWidget(
              text: text,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}