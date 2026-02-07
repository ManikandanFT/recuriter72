// import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
// import 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/controller/terms_and_conditions_controller.dart';
// import 'package:flutter/material.dart';
// class TermsAndConditionView extends GetView<TermsAndConditionController> {
//   const TermsAndConditionView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder(
//       init: TermsAndConditionController(),
//       builder: (termsAndConditionController) {
//         return Scaffold(
//           backgroundColor: AppColors.lightBackgroundColor,
//           appBar: AppCustomAppbarWidget(
//             title: AppStrings.termsAndCondition,
//             showBackButton: true,
//             onBackTap: () {
//               Get.back();
//             },
//           ),
//           body: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
//             // padding: const EdgeInsets.symmetric(vertical: 16),
//             //width: screenUtil.width(context: context),
//             //height: screenUtil.height(context: context)  - 40,
//             // Adjust height to fill below app bar
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(15),
//               color: AppColors.whiteColor,
//               border: Border.all(color: AppColors.border),
//             ),
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.only(bottom: 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 16),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.acceptanceOfTermsTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 10),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.acceptanceOfTermsDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.eligibilityTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.eligibilityDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.userServicesProvided,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.userServicesProvidedDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                       termsAndConditionController
//                             .bulletText(AppStrings.userServicesProvidedDescriptionOne),
//                       termsAndConditionController
//                             .bulletText(AppStrings.userServicesProvidedDescriptionTwo),
//                      termsAndConditionController
//                             .bulletText(AppStrings.userServicesProvidedDescriptionThree),
//                         termsAndConditionController
//                             .bulletText(AppStrings.userServicesProvidedDescriptionFour),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.userResponsibilitiesTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.userResponsibilitiesDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.userResponsibilitiesDescriptionTwo,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.paymentsAndSubscriptionsTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.paymentsAndSubscriptionsDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.paymentsAndSubscriptionsDescriptionTwo,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.noGuaranteeOfEmploymentTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.noGuaranteeOfEmploymentDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.intellectualPropertyTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.intellectualPropertyDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.limitationOfLiabilityTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.limitationOfLiabilityDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//
//                   const SizedBox(height: 8),
//
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         termsAndConditionController
//                             .bulletText(AppStrings.limitationOfLiabilityDescriptionOne),
//                         termsAndConditionController
//                             .bulletText(AppStrings.limitationOfLiabilityDescriptionTwo),
//                         termsAndConditionController
//                             .bulletText(AppStrings.limitationOfLiabilityDescriptionThree),
//
//                       ],
//                     ),
//                   ),
//
//
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.terminationOfAccountsTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.terminationOfAccountsDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.changesToTermsTitle,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 45.0, right: 15),
//                     child: AppCustomTextWidget(
//                       text: AppStrings.changesToTermsDescription,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       color: AppColors.text,
//                       maxLines: null,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }



import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/controller/terms_and_conditions_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class TermsAndConditionView extends GetView<TermsAndConditionController> {
  const TermsAndConditionView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TermsAndConditionController>(
      init: TermsAndConditionController(),
      builder: (termsAndConditionController) {
        return Scaffold(
          appBar: AppCustomAppbarWidget(
            title: AppStrings.termsAndCondition,
            showBackButton: true,
            onBackTap: () => Get.back(),
          ),
          backgroundColor: AppColors.lightBackgroundColor,
          body: Obx(() {
            if (termsAndConditionController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (termsAndConditionController.hasError.value) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppCustomTextWidget(
                      text: termsAndConditionController.errorMessage.value,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => termsAndConditionController.fetchTermsAndConditions(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppColors.whiteColor,
                border: Border.all(color: AppColors.border),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...termsAndConditionController.termsAndConditionsItems.asMap().entries.map(
                          (entry) => _buildSection(
                        termsAndConditionController,
                        entry.value,
                        entry.key + 1, // Serial number starts from 1
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildSection(
      TermsAndConditionController controller,
      TermsAndConditionsItem item,
      int serialNumber,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title with S.No
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCustomTextWidget(
                text: '$serialNumber. ',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              Expanded(
                child: AppCustomTextWidget(
                  text: item.title,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Description (if available)
        if (item.description != null && item.description!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 45.0, right: 10),
            child: AppCustomTextWidget(
              text: item.description!,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),

        if (item.description != null && item.description!.isNotEmpty)
          const SizedBox(height: 10),

        // Points (if available)
        if (item.points.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 45.0, right: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: item.points.map((point) => controller.bulletText(point)).toList(),
            ),
          ),

        // Content (if available)
        if (item.content != null && item.content!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 45.0, right: 10, top: 8),
            child: AppCustomTextWidget(
              text: item.content!,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),

        const SizedBox(height: 25),
      ],
    );
  }
}