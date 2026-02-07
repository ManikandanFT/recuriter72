// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/controller/about_screen_controller.dart';
// import 'package:flutter/material.dart';
//
// class AboutScreenView extends GetView<AboutScreenController> {
//   const AboutScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<AboutScreenController>(builder: (aboutScreenController) {
//       return Scaffold(
//         backgroundColor: AppColors.lightBackgroundColor,
//         appBar: AppCustomAppbarWidget(
//           title: AppStrings.aboutUs,
//           showBackButton: true,
//           onBackTap: () {
//             Get.back();
//           },
//         ),
//         body: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//           child: Column(
//             children: [
//               // ----------- About Info Card -----------
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 18),
//                 padding: const EdgeInsets.only(top: 12, bottom: 17),
//                 //width: screenUtil.width(context: context),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: AppColors.whiteColor,
//                   border: Border.all(color: AppColors.border),
//                 ),
//                 child: Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 25.0, vertical: 10),
//                       child: AppCustomTextWidget(
//                         text: AppStrings.aboutFirst,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: AppColors.text,
//                         maxLines: null,
//                         overflow: TextOverflow.visible,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                       child: AppCustomTextWidget(
//                         text: AppStrings.aboutSecond,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: AppColors.text,
//                         maxLines: null,
//                         overflow: TextOverflow.visible,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 20),
//
//               // ----------- Contact Info Card -----------
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 18),
//                 padding:
//                 const EdgeInsets.only(top: 12, bottom: 17, left: 25, right: 25),
//                 width: screenUtil.width(context: context),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: AppColors.whiteColor,
//                   border: Border.all(color: AppColors.border),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     AppCustomTextWidget(
//                       text: AppStrings.contactUs,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                       color: AppColors.black,
//                       textAlign: TextAlign.start,
//                     ),
//                     const SizedBox(height: 4),
//                     AppCustomTextWidget(
//                       text: AppStrings.officeAddress,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.text,
//                     ),
//                     const SizedBox(height: 4),
//                     AppCustomTextWidget(
//                       text: AppStrings.enterOfficeAddressHere,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text.withAlpha(220),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     const SizedBox(height: 8),
//                     AppCustomTextWidget(
//                       text: AppStrings.customSupport,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.text,
//                     ),
//                     const SizedBox(height: 4),
//                     AppCustomTextWidget(
//                       text: AppStrings.supportAT,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text.withAlpha(220),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     const SizedBox(height: 8),
//                     Row(
//                       children: [
//                         AppCustomTextWidget(
//                           text: AppStrings.website,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: AppColors.text,
//                         ),
//                         const SizedBox(width: 5),
//                         AppCustomTextWidget(
//                           text: AppStrings.websiteValues,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w400,
//                           color: AppColors.text.withAlpha(220),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 20),
//
//               // ----------- Social Media Row (Evenly Spaced Cards) -----------
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 18),
//                 padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                 width: screenUtil.width(context: context),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: AppColors.whiteColor,
//                   border: Border.all(color: AppColors.border),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly, // ✅ equal spacing
//                   children: aboutScreenController.socialImages.map((img) {
//                     return Card(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(40),
//                       ),
//                       color: AppColors.whiteColor,
//                       child: Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: SizedBox(
//                           width: 24,
//                           height: 24,
//
//                           child: Image.asset(
//                           img,
//                           width: 20,
//                           fit: BoxFit.contain,
//                         ),
//                         ),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }

import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/controller/about_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class AboutScreenView extends GetView<AboutScreenController> {
  const AboutScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AboutScreenController>(builder: (aboutScreenController) {
      return Scaffold(
        backgroundColor: AppColors.lightBackgroundColor,
        appBar: AppCustomAppbarWidget(
          title: AppStrings.aboutUs,
          showBackButton: true,
          onBackTap: () {
            Get.back();
          },
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // ----------- About Info Card -----------
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 18),
                padding: const EdgeInsets.only(top: 12, bottom: 17),
                //width: screenUtil.width(context: context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: AppColors.whiteColor,
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25.0, vertical: 10),
                      child: AppCustomTextWidget(
                        text: AppStrings.aboutFirst,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                        maxLines: null,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: AppCustomTextWidget(
                        text: AppStrings.aboutSecond,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                        maxLines: null,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ----------- Contact Info Card -----------
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 18),
                padding:
                const EdgeInsets.only(top: 12, bottom: 17, left: 25, right: 25),
                width: screenUtil.width(context: context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: AppColors.whiteColor,
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppCustomTextWidget(
                      text: AppStrings.contactUs,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 4),
                    AppCustomTextWidget(
                      text: AppStrings.officeAddress,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                    const SizedBox(height: 4),
                    AppCustomTextWidget(
                      text: AppStrings.enterOfficeAddressHere,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text.withAlpha(220),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      //overflow: TextOverflow.visible,

                    ),
                    const SizedBox(height: 8),
                    AppCustomTextWidget(
                      text: AppStrings.customSupport,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                    const SizedBox(height: 4),
                    AppCustomTextWidget(
                      text: AppStrings.supportAT,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text.withAlpha(220),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        AppCustomTextWidget(
                          text: AppStrings.website,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text,
                        ),
                        const SizedBox(width: 5),
                        AppCustomTextWidget(
                          text: AppStrings.websiteValues,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withAlpha(220),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ----------- Social Media Row (Evenly Spaced Cards) -----------
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 18),
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                width: screenUtil.width(context: context),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: AppColors.whiteColor,
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: aboutScreenController.socialLinks.map((item) {
                    return InkWell(
                      onTap: () {
                        controller.openUrl(item["url"]!);
                      },
                      borderRadius: BorderRadius.circular(40),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                        color: AppColors.whiteColor,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: Image.asset(
                              item["image"]!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                // child: Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly, // ✅ equal spacing
                //   children: aboutScreenController.socialImages.map((img) {
                //     return Card(
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(40),
                //       ),
                //       color: AppColors.whiteColor,
                //       child: Padding(
                //         padding: const EdgeInsets.all(20.0),
                //         child: SizedBox(
                //           width: 24,
                //           height: 24,
                //
                //           child: Image.asset(
                //             img,
                //             width: 20,
                //             fit: BoxFit.contain,
                //           ),
                //         ),
                //       ),
                //     );
                //   }).toList(),
                // ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      );
    });
  }
}

