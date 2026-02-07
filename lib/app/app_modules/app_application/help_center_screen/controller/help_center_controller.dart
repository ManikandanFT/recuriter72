import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:flutter/material.dart';

class HelpCenterController extends GetxController {
  final helpList = [
    {
      "title": AppStrings.isThereAFreePlanForSchools,
      "des": AppStrings.isThereAFreePlanForSchoolsAns,
    },
    {
      "title": AppStrings.whatAreTheBenefitsOfPaidSubscriptions,
      "des": AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAns,
    },
    {
      "title": AppStrings.canIRepostTheJob,
      "des": AppStrings.canIRepostTheJobAns,
    },
    {
      "title": AppStrings.whereCanIFindTheSubscriptionDetails,
      "des": AppStrings.whereCanIFindTheSubscriptionDetailsAns,
    },
    {
      "title": AppStrings.howCanIPayForASubscription,
      "des": AppStrings.howCanIPayForASubscriptionAns,
    },
    {
      "title": AppStrings.canICancelMySubscriptionAnytime,
      "des": AppStrings.canICancelMySubscriptionAnytimeAns,
    },
    {
      "title": AppStrings.willIGetARefundIfICancelEarly,
      "des": AppStrings.willIGetARefundIfICancelEarlyAns,
    },
    {
      "title": AppStrings.canMultipleStaffMembersUseOneSubscription,
      "des": AppStrings.canMultipleStaffMembersUseOneSubscriptionAns,
    },
  ];

  // Back button
  void onBackIconTapAction() {
    Get.back();
  }

  Widget buildHelpList(BuildContext context, String title, String description) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      //padding: const EdgeInsets.only(left: 12, right: 12),
      padding: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColors.whiteColor,
        border: Border.all(color: AppColors.border),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: AppCustomTextWidget(
            text: title,
            fontSize: 16,
            color: AppColors.black,
            fontWeight: FontWeight.w600,
            overflow: TextOverflow.visible,
          ),

          trailing: Icon(
            Icons.keyboard_arrow_down,
            color: Colors.grey.withOpacity(0.5),
          ),
          children: [
            Divider(
              indent: 15,
              endIndent: 15,
              color: Colors.grey.withOpacity(0.3),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12,left: 8,bottom: 12),
              child: (title == AppStrings.whatAreTheBenefitsOfPaidSubscriptions)
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppCustomTextWidget(
                          text: AppStrings
                              .whatAreTheBenefitsOfPaidSubscriptionsAns,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                        const SizedBox(height: 8),
                        bulletListWidget(),
                      ],
                    )
                  //Padding(
                  //padding: const EdgeInsets.all(12),
                  //child:
                  : AppCustomTextWidget(
                      text: description,
                      maxLines: 15,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                      overflow: TextOverflow.visible,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bulletListWidget() {
    final List<String> points = [
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsOne,
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsTwo,
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsThree,
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsFour,
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsFive,
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsSix,
      AppStrings.whatAreTheBenefitsOfPaidSubscriptionsAnsSeven,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: points
          .map(
            (point) => Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "• ",
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: Colors.grey,
                    ),
                  ),
                  // bullet dot
                  Expanded(
                    child: AppCustomTextWidget(
                      text: point,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
