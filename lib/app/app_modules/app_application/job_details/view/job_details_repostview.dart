import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';

class JobDetailScreenrepostView extends GetView<JobDetailController> {
  const JobDetailScreenrepostView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.jobdeatils,
        showBackButton: true,
        onBackTap: () {
            Get.offAllNamed(
              AppRoutes.dashBoardScreen,
              arguments: {'selectedTab': 2, 'postInnerTab': 0}, // 0 = active post
            );
        },
      ),
      body:
      Obx(() {
        final job = controller.jobData;

        if (job.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        final imageUrl = job['school_image']?.toString().isNotEmpty == true
            ? job['school_image']
            : AppImages.schoolImage;

        final address = job['address'];
        final location = address != null
            ? "${address['city'] ?? ''}, ${address['state'] ?? ''}"
            : "Location not available";

        return Column(
          children: [
            Expanded(
              child:
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: JobDetailCardWidget(
                  schoolName: job['school_name'] ?? '-',
                  jobTitle: job['job_role'] ?? '-',
                  logoImage: imageUrl,
                  tags: [
                    job['work_type'] ?? '',
                    job['subject'] ?? '',
                  ],
                  requiredExperience: job['experience'] ?? '-',
                  compartmentLevel: job['compartment_level'] ?? '-',
                  qualification: job['education_qualification'] ?? '-',
                  expectedSalary:
                  "₹${job['expected_salary_min'] ?? '-'} – ₹${job['expected_salary_max'] ?? '-'} /month",
                  location: location,
                  postedDateText: job['posted_text'] ?? '',
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}