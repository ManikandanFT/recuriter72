import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/controller/privacy_policy_controller.dart';
import 'package:talent_force_recruiter/app/app_repositories/model/privacy_policy_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PrivacyPolicyController>(
      init: PrivacyPolicyController(),
      builder: (privacyPolicyController) {
        return Scaffold(
          appBar: AppCustomAppbarWidget(
            title: AppStrings.privacyPolicy,
            showBackButton: true,
            onBackTap: () => Get.back(),
          ),
          backgroundColor: AppColors.lightBackgroundColor,
          body: Obx(() {
            if (privacyPolicyController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (privacyPolicyController.hasError.value) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppCustomTextWidget(
                      text: privacyPolicyController.errorMessage.value,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => privacyPolicyController.fetchPrivacyPolicy(),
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
                    ...privacyPolicyController.privacyPolicyItems.asMap().entries.map(
                          (entry) => _buildSection(
                        privacyPolicyController,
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
      PrivacyPolicyController controller,
      PrivacyPolicyItem item,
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