import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/controller/refund_and_cancellation_policy_controller.dart';

class RefundAndCancellationPolicyView extends GetView<RefundAndCancellationPolicyController> {
  const RefundAndCancellationPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: RefundAndCancellationPolicyController(),
      builder: (refundAndCancellationPolicyController) {
        return Scaffold(
          backgroundColor: AppColors.lightBackgroundColor,
          appBar:
          //AppBar(title: Text("Refund and Cancellation Policy")),
           AppCustomAppbarWidget(
             title: AppStrings.refundAndCancellationPolicyWithSpace,


            showBackButton: true,
            onBackTap: () {
              Get.back();
            },
           ),

          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            // padding: const EdgeInsets.symmetric(vertical: 16),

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
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: AppCustomTextWidget(
                      text: AppStrings.subscriptionCancellation,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 45.0, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.subscriptionCancellationOne),
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.subscriptionCancellationTwo),


                      ],
                    ),
                  ),



                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: AppCustomTextWidget(
                      text: AppStrings.refundPolicy,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 45.0, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.refundPolicyOne),
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.refundPolicyTwo),
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.refundPolicyThree),
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.refundPolicyFour),

                      ],
                    ),
                  ),


                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: AppCustomTextWidget(
                      text: AppStrings.refundExceptions,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),

                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 45.0, right: 15),
                    child: AppCustomTextWidget(
                      text: AppStrings.refundExceptionsDesc,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                      maxLines: null,
                      overflow: TextOverflow.visible,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Padding(
                    padding: const EdgeInsets.only(left: 45.0, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.refundExceptionsOne),
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.refundExceptionsTwo),

                      ],
                    ),
                  ),
                  const SizedBox(height: 20),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: AppCustomTextWidget(
                      text: AppStrings. planUpgradesDowngrades,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 45.0, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        refundAndCancellationPolicyController
                            .bulletText(AppStrings.planUpgradesDowngradesOne),



                      ],
                    ),
                  ),






                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
