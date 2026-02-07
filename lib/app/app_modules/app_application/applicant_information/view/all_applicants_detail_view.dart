import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_utils/app_icons/app_icons.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../../../app_widgets/app_custom_subscription_widget/app_custom_subscription_widget.dart';
import '../../subscription/subscription_plans/controller/subscription_plans_controller.dart';
import '../../subscription/subscription_plans/view/subscription_plans_view.dart';
import '../controller/all_applicants_detail_controller.dart';
import 'package:flutter/gestures.dart';


class AllApplicantsDetailView extends GetView<AllApplicantsDetailController> {
  const AllApplicantsDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final p = controller.candidate.profile?.profile;
    final a = controller.candidate.profile?.address;
    final summary = controller.candidate.profile?.summary;
    final workExperience = controller.candidate.profile?.workExperience ?? [];
    final salary = controller.candidate.profile?.expectedSalary;
    final course = controller.candidate.profile?.course;
    final eduList = controller.candidate.profile?.education ?? [];
    final edu = eduList.isNotEmpty ? eduList.first : null;
    final teaching = controller.candidate.profile?.teachingExperience;

    final demoVideos = controller.candidate.profile?.demoVideos ?? [];
    final firstDemoVideo = demoVideos.isNotEmpty ? demoVideos[0] : null;

    return
      Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.candidateinformation,
        showBackButton: true,
        onBackTap: () {
          Get.back();
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Obx(() {
                  // Disable "Not Selected" button if loading or if applicant is already in a stage
                  // where this action doesn't make sense (e.g., demo request stage from notification)
                  final bool canAct = controller.canMarkAsNotSelected();
                  return AppCustomElevatedButtonWidget(
                    buttonName: controller.isLoading.value
                        ? "Please wait..."
                        : AppStrings.notselected,
                    onPressed: (controller.isLoading.value || !canAct)
                        ? null
                        : () => controller.notseletedrequestDemo(),
                    backgroundColor: canAct ? AppColors.whiteColor : Colors.grey.shade300,
                    textColor: canAct ? AppColors.text : Colors.grey.shade500,
                  );
                }),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Obx(() {
                  // Disable "Request Demo" button if loading or if applicant is already in
                  // demo request stage or later stages
                  final bool canAct = controller.canRequestDemo();
                  return AppCustomElevatedButtonWidget(
                    buttonName: controller.isLoading.value
                        ? "Please wait..."
                        : AppStrings.requestdemo,
                    onPressed: (controller.isLoading.value || !canAct)
                        ? null
                        : () => controller.requestDemo(),
                    backgroundColor: canAct ? AppColors.green : Colors.grey.shade300,
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      body:


      Column(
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
                        backgroundImage: (p?.profileImg?.isNotEmpty == true)
                            ? NetworkImage(p!.profileImg)
                            : AssetImage(AppImages.applicatepersonImage) as ImageProvider,
                      ),
                      const SizedBox(height: 10),
                      AppCustomTextWidget(
                        text: p?.name ?? "-",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                   SizedBox(height: 25),

                    // Contact Information Section - Wrapped in Obx for reactivity
                    Obx(() => !controller.canShowContactInfo()
                      ? Container(
                        margin: const EdgeInsets.symmetric(horizontal: 18),
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFD9D9D9)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            /// LEFT TITLE
                            const AppCustomTextWidget(
                              text: AppStrings.contactinformation,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF333333),
                            ),

                            /// RIGHT SUBSCRIBE + ICON
                            GestureDetector(
                              onTap: () {
                                Get.put(SubscriptionController());
                               Get.dialog( SubscriptionDialog());
                              },
                              child: Row(
                                children: [

                                  AppCustomTextWidget(
                                    text: AppStrings.subscribe,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color:Color(0xFF00AA5B),
                                  ),
                                  const SizedBox(width: 6),
                                  Image.asset(
                                   AppIcons.goldcircledoticon,   // <-- your icon here
                                    width: 17,
                                    height: 17,
                                  ),



                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                      : const SizedBox.shrink(),
                    ),


                    // Contact Information - Full Details (when plan allows)
                    Obx(() => controller.canShowContactInfo()
                    ? Container(
                      margin: const EdgeInsets.symmetric(horizontal: 18),
                      padding: const EdgeInsets.only(top: 12, bottom: 17),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColors.whiteColor,
                        border: Border.all(color: AppColors.border),),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(padding: EdgeInsets.symmetric(
                              horizontal: 15), child: AppCustomTextWidget(
                            text: AppStrings.contactinformation,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,),),
                          const SizedBox(height: 8),
                          Padding(padding: const EdgeInsets.symmetric(
                              horizontal: 25), child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppCustomTextWidget(
                                text: p?.email ?? "-",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: "+91 ${p?.phone ?? "-"}",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: "${a?.city ?? "-"}, ${a?.state ??
                                    "-"} - ${a?.pincode ?? "-"}",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,),
                            ],
                          ),
                          ),
                        ],
                      ),
                    )
                    : const SizedBox.shrink(),
                    ),

                  const SizedBox(height: 10),

                  // WORK EXPERIENCE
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
                            text: "Work Experience",
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (workExperience.isNotEmpty)
                          ...workExperience.asMap().entries.map((entry) {
                            final index = entry.key;
                            final exp = entry.value;

                            // Check if the candidate is a fresher
                            final isFresher = exp.jobRole?.toLowerCase() == 'fresher';

                            if (isFresher) {
                              // Fresher case: Show only "Fresher" and "No prior work experience"
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const AppCustomTextWidget(
                                      text: "Fresher",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.heading,
                                    ),
                                    const SizedBox(height: 5),
                                    const Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: AppCustomTextWidget(
                                        text: "No prior work experience",
                                        fontSize: 14,
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            // Experienced candidate case
                            final duration = controller.calculateDuration(exp);

                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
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
                                  Obx(() {
                                    final expanded = controller.workExpandStates[index];
                                    final desc = exp.description?.trim() ?? "";

                                    if (desc.isEmpty) return const SizedBox();

                                    final isLong = desc.length > 70;
                                    final shortText = isLong ? "${desc.substring(0, 70)}..." : desc;

                                    return Padding(
                                      padding: const EdgeInsets.only(left: 10, top: 5),
                                      child: Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: expanded ? desc : shortText,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: AppColors.text,
                                                fontFamily: AppFonts.urbanist,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            if (isLong)
                                              TextSpan(
                                                text: expanded ? " See less" : " See more",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: AppColors.green,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: AppFonts.urbanist,
                                                ),
                                                recognizer: TapGestureRecognizer()
                                                  ..onTap = () {
                                                    controller.workExpandStates[index] = !controller.workExpandStates[index];
                                                  },
                                              ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            );
                          })
                        else
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: AppCustomTextWidget(
                              text: "No work experience",
                              fontSize: 14,
                              color: AppColors.text,
                              fontWeight: FontWeight.w400,
                            ),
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
                            text: (edu != null)
                                ? "${edu.degree ?? "-"}${edu.specialization?.isNotEmpty == true ? " - ${edu.specialization}" : ""}"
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
                                text: edu?.collegeName ?? "College name not provided",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: edu != null
                                    ? "${edu.fromYear ?? '-'} - ${edu.toYear ?? '-'}"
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
                            text: (teaching != null)
                                ? "${teaching.degree ?? "-"}${teaching.specialization?.isNotEmpty == true ? " - ${teaching.specialization}" : ""}"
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
                                text: teaching?.collegeName ?? "College name not provided",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: (teaching != null)
                                    ? "${teaching.fromMonth ?? '-'} ${teaching.fromYear ?? '-'} - ${teaching.toMonth ?? '-'} ${teaching.toYear ?? '-'}"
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
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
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
                                  const SizedBox(height: 5),
                                  AppCustomTextWidget(
                                    text: "₹${salary?.currentSalary ?? "-"}",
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
                                    text: "₹${salary?.expectedSalary ?? "-"}",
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
                            children: [
                              if (controller.candidate.profile?.languagesProficiency != null &&
                                  controller.candidate.profile!.languagesProficiency!.isNotEmpty)
                                ...controller.candidate.profile!.languagesProficiency!
                                    .map((lang) => _buildLanguageItem(
                                  lang.language,
                                  lang.proficiency,
                                ))
                                    .toList()
                              else
                                const AppCustomTextWidget(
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
                  // Resume Section - Subscribe prompt (wrapped in Obx)
                  Obx(() => !controller.canShowContactInfo()
                    ? Container(
                      margin: const EdgeInsets.symmetric(horizontal: 18),
                      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColors.whiteColor,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const AppCustomTextWidget(
                            text: AppStrings.resume,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.heading,
                          ),

                          GestureDetector(
                            onTap: () {
                              Get.put(SubscriptionController());
                             Get.dialog( SubscriptionDialog());
                            },
                            child: Row(
                              children: [

                                AppCustomTextWidget(
                                  text: AppStrings.subscribe,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color:Color(0xFF00AA5B),
                                ),
                                const SizedBox(width: 6),
                                Image.asset(
                                  AppIcons.goldcircledoticon,   // <-- your icon here
                                  width: 17,
                                  height: 17,
                                ),

                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                    : const SizedBox.shrink(),
                  ),

                  // Resume Section - Full Details (wrapped in Obx)
                  Obx(() => controller.canShowContactInfo()
                  ? Container(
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
                            final url = controller.candidate.profile?.profile?.resumePath;

                            if (url?.isNotEmpty == true) {
                              Get.toNamed(
                                AppRoutes.pdfviewer,
                                arguments: {"url": url!},
                              );
                            } else {
                              showStyledErrorSnackBar("Resume not uploaded");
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
                                        text: controller.candidate.profile?.profile?.resumeName
                                            ?.split('/')
                                            .last ??
                                            "Resume",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        color: AppColors.text,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      const SizedBox(height: 4),
                                      AppCustomTextWidget(
                                        text: controller.candidate.profile?.profile?.resumeSize ?? " - ",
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
                  )
                  : const SizedBox.shrink(),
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
                              showStyledErrorSnackBar("No demo video uploaded");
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
                                        text: firstDemoVideo != null
                                            ? (firstDemoVideo.name.isNotEmpty ? firstDemoVideo.name : "Demo Video")
                                            : "No demo video",
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        color: AppColors.text,
                                      ),
                                      const SizedBox(height: 4),
                                      AppCustomTextWidget(
                                        text: firstDemoVideo?.size ?? " - ",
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
    );
  }

  Widget _buildLanguageItem(String language, String proficiency) {
    return Column(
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
    );
  }

}


