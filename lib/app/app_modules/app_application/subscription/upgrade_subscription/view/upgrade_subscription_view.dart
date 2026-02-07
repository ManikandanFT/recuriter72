
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/upgrade_subscription/controller/upgrade_subscription_controller.dart';
// import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
// import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
//
// import '../../subscription_plans/controller/PaymentController.dart';
//
//
// class UpgradeSubscriptionView extends StatelessWidget {
//   const UpgradeSubscriptionView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<UpgradeSubscriptionController>();
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         surfaceTintColor: Colors.transparent,
//         automaticallyImplyLeading: false,
//         centerTitle: true,
//         leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: AppColors.darkGreyColor),
//             onPressed: () {
//               Get.closeAllSnackbars();
//               Get.back();
//             }
//         ),
//         titleSpacing: 0,
//         toolbarHeight: kToolbarHeight + 10,
//         elevation: 0,
//         title: Obx(()=>
//             Row(
//               mainAxisSize: MainAxisSize.min, // IMPORTANT → keeps title centered
//               children: [
//             Text( "Upgrade to ${controller.upgradeSummary.value?.data.newPlan ?? ""}",
//            textAlign: TextAlign.center,
//            overflow: TextOverflow.visible,
//            maxLines: 1,
//        style: const TextStyle(color:AppColors.heading,
//          fontWeight: FontWeight.bold,
//          fontFamily: AppFonts.urbanist,
//          fontSize: 20,
//        ),),
//                 SizedBox(width: 2),
//
//                 Image.asset(AppIcons.enterpriseIcon,
//               height: 30,
//                   width: 30,)
//               ]
//             ),
//
//       ),),
//
//         body: Container(
//          width: double.infinity,
//          decoration: const BoxDecoration(
//          gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           stops: const [0, 0.15],
//           colors: [
//             Colors.greenAccent,
//             AppColors.background, // bottom fade color
//           ],
//         ),
//       ),
//       child:
//
//       Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final summary = controller.upgradeSummary.value;
//
//         if (summary == null) {
//           return const Center(child: Text("No summary available"));
//         }
//
//         final data = summary.data;
//         final price = data.priceDetails;
//
//         return SafeArea(
//           child:   Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 10),
//             child:Column(
//             children: [
//               SizedBox(height: 20,child:
//                   Padding(padding:EdgeInsets.symmetric(horizontal: 10),
//             child:
//             AppCustomTextWidget(
//                       text:
//                       AppStrings.enterpriseDesignedForLeadingSchoolsDes,
//                       textAlign: TextAlign.center,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w500,
//                       color: AppColors.darkGreyColor,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//             ),
//               SizedBox(height: 20),
//               Padding(padding: EdgeInsets.only(top: 40),
//                 child: Container(
//                   width: 150,
//                 padding: EdgeInsets.all(4),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: Colors.greenAccent.shade100,
//                     width: 2,
//                   ),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                    mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     AppCustomTextWidget(
//                       text: data.newPlan,
//                       fontSize: 14,
//                       color: AppColors.darkGreyColor,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ],
//                 ),
//                 // )
//               ),
//               ),
//             SizedBox(height: 20),
//
//             // ------------------ CONTENT BODY ------------------
//             Column(
//                   children: [
//                     AppCustomTextWidget(
//                       text:
//                       //isEnterprise
//                            AppStrings.enterpriseDesignedForLeadingSchools,
//                       fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.darkGreyColor,
//
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     // Benefit list
//                     ...data.features.map(_benefitItem).toList(),
//
//                    // const SizedBox(height: 80),
//                     SizedBox(height: MediaQuery.of(context).size.height * 0.095),
//                     //PRICE
//
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Baseline(
//                           baseline: 35, // adjust until perfect
//                           baselineType: TextBaseline.alphabetic,
//                         child: Text(
//                           "₹${price.newPlanPrice} ",
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.text,
//                             decoration: TextDecoration.lineThrough,
//                             decorationThickness: 1,
//                               decorationColor: AppColors.text
//                           ),
//                         ),
//                         ),
//
//                           Text(
//                           "₹ ${price.finalPayable}",
//                             style: const TextStyle(
//                             fontSize: 35,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//
//                         Baseline(
//                           baseline: 35, // adjust until perfect
//                           baselineType: TextBaseline.alphabetic,
//                       child:
//                       AppCustomTextWidget(
//                         text: "/ 6 months",
//                         fontSize: 14,
//                             color:AppColors.text ,
//                         fontWeight: FontWeight.w400,
//                           ),
//                         ),
//
//                       ],
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     AppCustomTextWidget(
//                         text: AppStrings.upgradeSubscriptionNote ,
//                         fontSize: 14,
//                         textAlign: TextAlign.center,
//                         overflow: TextOverflow.visible,
//                         color: AppColors.darkGreyColor,
//                         fontWeight: FontWeight.w400 ),
//                     SizedBox(height: 10),
//
//                     AppCustomElevatedButtonWidget(
//                       buttonName:AppStrings.upgradeNow,
//
//                       textSize: 16,
//
//
//                       // TO DO RAZOR PAY INTEGRATION
//
//                       // onPressed: () => Get.toNamed(AppRoutes.subscriptionPlans),
//                       onPressed: () {
//                         final pc = Get.put(PaymentController());
//
//                         // Convert rupees to paise (double → int)
//                         int amountInPaise = (double.parse(price.finalPayable.toString()) * 100).toInt();
//                         pc.openCheckout(
//                             amount: amountInPaise
//                         );
//
//                       }
//
//
//                     ),
//
//                     const SizedBox(height: 10),
//                     _termsRow(),
//                   ],
//                 ),
//             ],
//         ),
//           ),
//         );
//       }),
//      ),
//     );
//   }
//
//
//   // ------------------ Benefit Item ------------------
//   Widget _benefitItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           const Icon(Icons.check, size: 15, color: AppColors.primary),
//           const SizedBox(width: 8),
//           Expanded(
//             child: AppCustomTextWidget(
//               text:
//               text,
//              fontSize: 14,
//                 overflow: TextOverflow.visible,
//                 fontWeight: FontWeight.w400,
//                 color: Colors.black87),
//             ),
//
//         ],
//       ),
//     );
//   }
//
//   // ------------------ Terms Row ------------------
//   Widget _termsRow() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
//               child: const Text(AppStrings.termsAndCondition,
//                   style: TextStyle(fontSize: 12, color: Colors.grey)),
//             ),
//             Container(height: 1, width: 100, color: Colors.grey),
//           ],
//         ),
//         const Text("  ·  ", style: TextStyle(color: Colors.grey)),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
//               child: const Text(AppStrings.privacyPolicy,
//                   style: TextStyle(fontSize: 12, color: Colors.grey)),
//             ),
//             Container(height: 1, width: 85, color: Colors.grey),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/upgrade_subscription/controller/upgrade_subscription_controller.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../subscription_plans/controller/PaymentController.dart';

class UpgradeSubscriptionView extends StatelessWidget {
  const UpgradeSubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UpgradeSubscriptionController>();
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.darkGreyColor),
            onPressed: () {
              Get.closeAllSnackbars();
              Get.back();
            }),
        titleSpacing: 0,
        toolbarHeight: kToolbarHeight + 10,
        elevation: 0,
        title: Obx(
              () => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Upgrade to ${controller.upgradeSummary.value?.data.newPlan ?? ""}",
                textAlign: TextAlign.center,
                overflow: TextOverflow.visible,
                maxLines: 1,
                style: const TextStyle(
                  color: AppColors.heading,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFonts.urbanist,
                  fontSize: 20,
                ),
              ),
              const SizedBox(width: 2),
              Image.asset(
                AppIcons.enterpriseIcon,
                height: 30,
                width: 30,
              )
            ],
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,  // keep transparent
        statusBarIconBrightness: Brightness.dark, // ANDROID → dark icons
        statusBarBrightness: Brightness.light,
      ),
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, 0.15],
            colors: [
              Colors.greenAccent,
              AppColors.background,
            ],
          ),
        ),

        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final summary = controller.upgradeSummary.value;

          if (summary == null) {
            return const Center(child: Text("No summary available"));
          }

          final data = summary.data;
          final price = data.priceDetails;

          return SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                child: Column(
                  children: [
                    SizedBox(height: screenHeight * 0.015),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: AppCustomTextWidget(
                        text: AppStrings
                            .enterpriseDesignedForLeadingSchoolsDes,
                        textAlign: TextAlign.center,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.darkGreyColor,
                        overflow: TextOverflow.visible,
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Container(
                        width: 150,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.greenAccent.shade100,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(child:
                            AppCustomTextWidget(
                              text: data.newPlan,
                              fontSize: 14,
                              textAlign: TextAlign.center,
                              color: AppColors.darkGreyColor,
                              fontWeight: FontWeight.w600,
                            ),)
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.01),

                    AppCustomTextWidget(
                      text: AppStrings.enterpriseDesignedForLeadingSchools,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGreyColor,
                    ),

                    SizedBox(height: screenHeight * 0.02),

                    ...data.features.map(_benefitItem).toList(),

                    SizedBox(height: screenHeight * 0.05),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "₹${price.newPlanPrice}  ",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.text,
                            decoration: TextDecoration.lineThrough,
                            decorationThickness: 1,
                            decorationColor: AppColors.text,
                          ),
                        ),
                        Text(
                          "₹ ${price.finalPayable}",
                          style: const TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        AppCustomTextWidget(
                          text: "/ 6 months",
                          fontSize: 14,
                          color: AppColors.text,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),

                    SizedBox(height: screenHeight * 0.015),

                    AppCustomTextWidget(

                        text: AppStrings.upgradeSubscriptionNote ,
                        fontSize: 14,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.visible,
                        color: AppColors.darkGreyColor,
                        fontWeight: FontWeight.w400 ),
                    SizedBox(height: 10),

                    AppCustomElevatedButtonWidget(
                     // buttonName:"Upgrade Now",
                        buttonName:AppStrings.upgradeNow,
                      textSize: 16,
                      // onPressed: () => Get.toNamed(AppRoutes.subscriptionPlans),
                      onPressed: () async {
                        // final pc = Get.put(PaymentController());
                        //
                        // // print("🔥 Selected Subscription ID: ${current.id}");
                        //
                        // // await pc.createOrderAndPay(subscriptionId: 4);
                        //
                        // pc.createOrderAndPay(subscriptionId: 4, isUpgrade: true);

                        final pc = Get.put(PaymentController());

                        final newPlanId = controller.upgradeSummary.value?.data.newplanid;
                        debugPrint("Upgrade send id : $newPlanId ");

                        if (newPlanId == null) {
                          showStyledErrorSnackBar("Unable to fetch open payment");
                          debugPrint("Unable to fetch plan ID");
                          return;
                        }

                        pc.createOrderAndPay(subscriptionId: newPlanId, isUpgrade: true);


                      }

//                       text: AppStrings.upgradeSubscriptionNote,
//                       fontSize: 14,
//                       textAlign: TextAlign.center,
//                       overflow: TextOverflow.visible,
//                       color: AppColors.darkGreyColor,
//                       fontWeight: FontWeight.w400,

//                     ),
//
//                     SizedBox(height: screenHeight * 0.02),
//
//                     AppCustomElevatedButtonWidget(
//                       buttonName: AppStrings.upgradeNow,
//                       textSize: 16,
//                       onPressed: () {
//                         final pc = Get.put(PaymentController());
//                         int amountInPaise =
//                         (double.parse(price.finalPayable.toString()) * 100)
//                             .toInt();
//                         pc.openCheckout(amount: amountInPaise);
//                       },
//                     ),
                    ),

                    SizedBox(height: screenHeight * 0.015),

                    _termsRow(),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _benefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check, size: 15, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: AppCustomTextWidget(
              text: text,
              fontSize: 14,
              overflow: TextOverflow.visible,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _termsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.termsAndConditionsScreen),
              child: const Text(
                AppStrings.termsAndCondition,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            Container(height: 1, width: 120, color: Colors.grey),
          ],
        ),
        const Text("  ·  ", style: TextStyle(color: Colors.grey)),
        Column(
          children: [
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.privacyPolicyScreen),
              child: const Text(
                AppStrings.privacyPolicy,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            Container(height: 1, width: 85, color: Colors.grey),
          ],
        ),
      ],
    );
  }
}
