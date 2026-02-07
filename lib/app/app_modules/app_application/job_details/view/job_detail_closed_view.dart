import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';



class JobDetailClosedScreenView extends GetView<JobDetailController> {
  const JobDetailClosedScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const AppCustomAppbarWidget(
        title: AppStrings.jobdeatils,
        showBackButton: true,
      ),
      body: Obx(() {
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
              child: SingleChildScrollView(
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
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: AppCustomElevatedButtonWidget(
                  buttonName: AppStrings.closepost,
                  backgroundColor: AppColors.primary,
                  onPressed: controller.closePost,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// class JobDetailClosedScreenView extends GetView<JobDetailController> {
//   const JobDetailClosedScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       appBar: const AppCustomAppbarWidget(
//         title: AppStrings.jobdeatils,
//         showBackButton: true,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: JobDetailCardWidget(
//                   schoolName: AppStrings.ckSchoolOfProgressiveEducation,
//                   jobTitle: AppStrings.environmentalScienceTeacher,
//                   logoImage: AppImages.schoolImage,
//                   tags: ["Full Time", "Science"],
//                   requiredExperience: "1 - 5 Years",
//                   compartmentLevel: "Secondary (Classes 9–10)",
//                   qualification: "M.Sc,B.Ed (Prefered)",
//                   expectedSalary: "₹25,000 – ₹30,000 /month",
//                   location: "Pudupalayam, Cuddalore",
//                   postedDateText: "Posted 1 Min ago, ends in 31 Aug.",
//                 ),
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: AppCustomElevatedButtonWidget(
//                 buttonName: AppStrings.repost,
//                 backgroundColor: AppColors.primary,
//                 onPressed: controller.repostJob,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }