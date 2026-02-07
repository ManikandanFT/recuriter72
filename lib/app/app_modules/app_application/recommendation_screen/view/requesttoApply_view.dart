import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/model/RecommendedUserModel.dart' as recommend;

import '../../../../app_utils/app_icons/app_icons.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../controller/requesttoapply_controller.dart';



class RequesttoapplyView extends GetView<RequesttoapplyController> {
  const RequesttoapplyView({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final recommend.RecommendedUserModel user = args["user"];
    final workExperience = user.workExperience;
    final education = user.education;
    final teachingExperience = user.teachingExperience;
    final languages = user.languagesProficiency;
    final demoVideos = user.demoVideos;
    final firstDemoVideo = demoVideos.isNotEmpty ? demoVideos[0] : null;
    final firstEducation = education.isNotEmpty ? education.first : null;
    final firstTeachingExp = teachingExperience.isNotEmpty ? teachingExperience.first : null;

    return Scaffold(
      backgroundColor: AppColors.lightBackgroundColor,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.candidateinformation,
        showBackButton: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Column(
                children: [
                  // Profile Header
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 58,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: user.profileImg.isNotEmpty
                            ? NetworkImage(user.profileImg)
                            : AssetImage(AppImages.hireEzeeProfileimage) as ImageProvider,
                      ),
                      const SizedBox(height: 10),
                      AppCustomTextWidget(
                        text: user.name,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Contact Information
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.contactinformation,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppCustomTextWidget(
                                text: user.email,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: "+91-${user.phone}",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: "${user.city}, ${user.state} - ${user.pincode}",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Work Experience
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.workexperience,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: _buildWorkExperienceSection(user.isFresher, workExperience),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Highest Qualification
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.highestQualification,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: firstEducation != null
                                ? "${firstEducation.degree ?? "-"} ${firstEducation.specialization != null ? "- ${firstEducation.specialization}" : ""}"
                                : "No education details",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppCustomTextWidget(
                                text: firstEducation?.collegeName ?? "College name not provided",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: firstEducation != null
                                    ? "${firstEducation.fromMonth} ${firstEducation.fromYear} - ${firstEducation.isPresent == 1 ? "Present" : "${firstEducation.toMonth} ${firstEducation.toYear}"}"
                                    : "-",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Teaching Qualification
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.teachingqualification,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: firstTeachingExp != null
                                ? "${firstTeachingExp.degree ?? "-"} ${firstTeachingExp.specialization != null ? "- ${firstTeachingExp.specialization}" : ""}"
                                : "No teaching qualification",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppCustomTextWidget(
                                text: firstTeachingExp?.collegeName ?? "College name not provided",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: firstTeachingExp != null
                                    ? "${firstTeachingExp.fromMonth} ${firstTeachingExp.fromYear} - ${firstTeachingExp.isPresent == 1 ? "Present" : "${firstTeachingExp.toMonth} ${firstTeachingExp.toYear}"}"
                                    : "-",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Expected Salary
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.ExpectedSalary,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                         SizedBox(height: 8),
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 15),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppCustomTextWidget(
                                    text: AppStrings.currentsalary,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.heading,
                                  ),
                                   SizedBox(height: 5),
                                  AppCustomTextWidget(
                                    text:   "₹${(user.currentSalary?.isNotEmpty == true) ? user.currentSalary : '  -'}",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.text,
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppCustomTextWidget(
                                    text: AppStrings.ExpectedSalary,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.heading,
                                  ),
                                  const SizedBox(height: 5),
                                  AppCustomTextWidget(
                                    text: "₹${(user.expectedSalary?.isNotEmpty == true) ? user.expectedSalary : '  -'}",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.text,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Languages
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.language,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: languages.isNotEmpty
                                ? languages.map((lang) => _buildLanguageItem(lang.language, lang.proficiency)).toList()
                                : [
                              AppCustomTextWidget(
                                text: " - ",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Resume
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.resume,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () {
                            if (user.resume?.url != null && user.resume!.url.isNotEmpty) {
                              Get.toNamed(
                                AppRoutes.pdfviewer,
                                arguments: {"url": user.resume!.url},
                              );
                            } else {
                              showStyledErrorSnackBar("Resume not available");
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF2F2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  AppIcons.pdfIcon,
                                  width: 36,
                                  height: 36,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppCustomTextWidget(
                                        text: user.resume?.name ?? "Resume",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        color: AppColors.text,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      const SizedBox(height: 4),
                                      AppCustomTextWidget(
                                        text: user.resume?.size ?? " - ",
                                        fontSize: 12,
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Demo Introduction
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    padding: const EdgeInsets.only(top: 12, bottom: 17),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: AppCustomTextWidget(
                            text: AppStrings.demointroduction,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () {
                            if (firstDemoVideo != null && firstDemoVideo.url.isNotEmpty) {
                              Get.toNamed(
                                AppRoutes.demointrocution,
                                arguments: {
                                  'videoURl': firstDemoVideo.url,
                                },
                              );
                            } else {
                              showStyledErrorSnackBar("No demo video available");
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF2F2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  AppIcons.videoIcon,
                                  width: 36,
                                  height: 36,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      AppCustomTextWidget(
                                        text: firstDemoVideo?.name.isNotEmpty == true
                                            ? firstDemoVideo!.name
                                            : "Demo Introduction",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        color: AppColors.text,
                                      ),
                                      const SizedBox(height: 4),
                                      AppCustomTextWidget(
                                        text: firstDemoVideo?.size.isNotEmpty == true
                                            ? firstDemoVideo!.size
                                            : " - ",
                                        fontSize: 12,
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Obx(() => AppCustomElevatedButtonWidget(
            buttonName: controller.isLoading.value
                ? "Please wait..."
                : "Request to Apply",
            backgroundColor: AppColors.primary,
            textColor: AppColors.whiteColor,
            textSize: 16,
            onPressed: controller.isLoading.value
                ? null
                : () => controller.requestApply(),
          )),
        ),
      ),
    );
  }

  Widget _buildWorkExperienceSection(bool isFresher, List<recommend.WorkExperience> workExperience) {
    // Check if user is fresher OR all work experiences are fresher entries
    final bool allAreFreshers = workExperience.isNotEmpty &&
        workExperience.every((exp) =>
            exp.isFresher == 1 || exp.jobRole?.toLowerCase() == 'fresher');

    if (isFresher || allAreFreshers) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          AppCustomTextWidget(
            text: "Fresher",
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.heading,
          ),
          SizedBox(height: 5),
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: AppCustomTextWidget(
              text: "No prior work experience",
              fontSize: 14,
              color: AppColors.text,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      );
    }

    // Filter out fresher entries and show only real work experience
    final realExperience = workExperience
        .where((exp) => exp.isFresher != 1 && exp.jobRole?.toLowerCase() != 'fresher')
        .toList();

    if (realExperience.isNotEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: realExperience.map((exp) => _buildWorkExperienceItem(exp)).toList(),
      );
    }

    return const AppCustomTextWidget(
      text: "No work experience Provided",
      fontSize: 14,
      color: AppColors.text,
      fontWeight: FontWeight.w400,
    );
  }

  Widget _buildWorkExperienceItem(recommend.WorkExperience exp) {
    final duration = _calculateDuration(exp);

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppCustomTextWidget(
                text: exp.jobRole ?? "-",
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.heading,
              ),
              const SizedBox(width: 5),
              AppCustomTextWidget(
                text: "($duration)",
                fontSize: 14,
                color: AppColors.text,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: AppCustomTextWidget(
              text: "${exp.schoolName ?? ''}, ${exp.location ?? ''}".replaceAll(RegExp(r'^, |, $'), '').trim().isEmpty
                  ? "-"
                  : "${exp.schoolName ?? ''}, ${exp.location ?? ''}".replaceAll(RegExp(r'^, |, $'), ''),
              fontSize: 14,
              color: AppColors.text,
              fontWeight: FontWeight.w400,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, top: 5),
            child: AppCustomTextWidget(
              text: (exp.fromMonth == null || exp.fromMonth!.isEmpty) && (exp.fromYear == null || exp.fromYear == 0)
                  ? "-"
                  : "${exp.fromMonth ?? ''} ${exp.fromYear ?? ''} - ${exp.isPresent == 1 ? "Present" : "${exp.toMonth ?? ''} ${exp.toYear ?? ''}"}".trim(),
              fontSize: 14,
              color: AppColors.text,
              fontWeight: FontWeight.w400,
            ),
          ),
          if (exp.description?.isNotEmpty == true)
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 5),
              child: AppCustomTextWidget(
                text: exp.description!,
                fontSize: 14,
                color: AppColors.text,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
    );
  }

  String _calculateDuration(recommend.WorkExperience exp) {
    // Parse start date
    int startYear = exp.fromYear ?? 0;
    int startMonth = _convertMonth(exp.fromMonth);

    // Parse end date
    int endYear;
    int endMonth;

    if (exp.isPresent == 1) {
      final now = DateTime.now();
      endYear = now.year;
      endMonth = now.month;
    } else {
      endYear = exp.toYear ?? 0;
      endMonth = _convertMonth(exp.toMonth);
    }

    // Calculate total months
    int totalMonths = ((endYear - startYear) * 12) + (endMonth - startMonth);

    if (totalMonths < 0) totalMonths = 0;

    int years = totalMonths ~/ 12;
    int months = totalMonths % 12;

    return "$years yrs $months mon";
  }

  int _convertMonth(String? month) {
    if (month == null) return 1;

    const months = {
      "January": 1,
      "February": 2,
      "March": 3,
      "April": 4,
      "May": 5,
      "June": 6,
      "July": 7,
      "August": 8,
      "September": 9,
      "October": 10,
      "November": 11,
      "December": 12,
    };

    return months[month] ?? 1;
  }


  Widget _buildLanguageItem(String language, String proficiency) {
    return Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppCustomTextWidget(
                text: language,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.heading,
              ),
              const Spacer(),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: AppCustomTextWidget(
              text: proficiency,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.text.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}


