import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/demo_video_screen/controller/demo_video_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:video_player/video_player.dart';

import '../../../../app_repositories/model/applicant_model.dart';
import '../../../../app_utils/app_icons/app_icons.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';

class DemoVideoView extends GetView<DemoVideoController> {
  const DemoVideoView({super.key});

  // Helper method to get profile image (handles both normal and notification flow)
  ImageProvider _getProfileImage(ProfileData? p, DemoVideoController controller) {
    // Try normal flow first
    final profileImg = p?.profile?.profileImg;
    if (profileImg != null && profileImg.isNotEmpty && profileImg.startsWith("http")) {
      // Convert HTTP to HTTPS for secure image loading
      final secureUrl = profileImg.replaceFirst("http://", "https://");
      return NetworkImage(secureUrl);
    }

    // Try notification flow
    final notificationImg = controller.notificationProfileImg;
    if (notificationImg != null && notificationImg.isNotEmpty && notificationImg.startsWith("http")) {
      return NetworkImage(notificationImg);
    }

    // Fallback to default image
    return AssetImage(AppImages.hireEzeeProfileimage);
  }

  // Helper method to get profile name (handles both normal and notification flow)
  String _getProfileName(ProfileData? p, DemoVideoController controller) {
    // Try normal flow first
    final name = p?.profile?.name;
    if (name != null && name.isNotEmpty) {
      return name;
    }

    // Try notification flow
    final notificationName = controller.notificationName;
    if (notificationName != null && notificationName.isNotEmpty) {
      return notificationName;
    }

    // Fallback
    return "-";
  }

  // Helper method to build language item widget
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

  @override
  Widget build(BuildContext context) {
    String wrapTextByWords(String text, int wordsPerLine) {
      List<String> words = text.split(" ");
      StringBuffer buffer = StringBuffer();

      for (int i = 0; i < words.length; i++) {
        buffer.write(words[i]);

        bool isLast = i == words.length - 1;
        bool breakLine = (i + 1) % wordsPerLine == 0;

        if (!isLast) {
          buffer.write(" ");
        }

        if (breakLine && !isLast) {
          buffer.write("\n");
        }
      }

      return buffer.toString();
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppCustomAppbarWidget(
        title: AppStrings.demoVideo,
        showBackButton: true,
        onBackTap: () {
          Get.back();
        },
      ),
      body: Obx(() {
        // Show loading indicator while fetching data from notification
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // Read controller data inside Obx to react to changes
        final jobId = controller.jobId;
        final candidate = controller.candidate;
        print("🔵 [VIEW] Candidate Loaded: ${candidate != null}");

        final p = candidate?.profile;
        print("🔵 [VIEW] Profile Exists: ${p != null}");

        final demoClass = controller.demoClass;
        print("🔵 [VIEW] DemoClass Exists: ${demoClass != null}");

        final classTitle = demoClass?.classTitle ?? "No Title";
        print("🔵 [VIEW] Class Title: $classTitle");

        final hasVideo =
            demoClass?.demoVideo != null &&
                (demoClass?.demoVideo?.url.isNotEmpty ?? false);
        print("🔵 [VIEW] Has Video: $hasVideo");

        if (demoClass?.demoVideo != null) {
          print("🔵 [VIEW] Video URL: ${demoClass!.demoVideo!.url}");
        } else {
          print("🔵 [VIEW] DemoVideo is NULL");
        }

        final message = demoClass?.message;
        print("🔵 [VIEW] Message: ${message ?? 'No message'}");

        print("🔵 [VIEW] ---------------------");

        // Extract profile data
        final profile = p?.profile;
        final address = p?.address;
        final workExperience = p?.workExperience ?? [];
        final salary = p?.expectedSalary;
        final eduList = p?.education ?? [];
        final edu = eduList.isNotEmpty ? eduList.first : null;
        final teaching = p?.teachingExperience;
        final demoVideos = p?.demoVideos ?? [];
        final firstDemoVideo = demoVideos.isNotEmpty ? demoVideos[0] : null;

        return Column(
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
                          backgroundImage: _getProfileImage(p, controller),
                        ),
                        const SizedBox(height: 10),
                        AppCustomTextWidget(
                          text: _getProfileName(p, controller),
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    // Demo Class Video Section
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 18),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColors.whiteColor,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AppCustomTextWidget(
                            text: AppStrings.demoClassTitle,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(12),
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: AppColors.whiteColor,
                              border: Border.all(color: AppColors.border),
                            ),
                            child: AppCustomTextWidget(
                              text: classTitle,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const AppCustomTextWidget(
                            text: AppStrings.demoClassVideo,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                          const SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {

                              final demoClassVideo = p?.demoClass?.demoVideo;

                              if (demoClassVideo != null && demoClassVideo.url.isNotEmpty) {
                                Get.toNamed(
                                  AppRoutes.demointrocution,
                                  arguments: {
                                    'videoURL': demoClassVideo.url,
                                    'videoType': 'demoClass',
                                  },
                                );
                              } else {
                                showStyledErrorSnackBar("Demo class video not uploaded");
                              }


                              // if (!hasVideo) {
                              //   showStyledErrorSnackBar(
                              //     message ?? "Demo video not uploaded yet!",
                              //   );
                              //   return;
                              // }
                              // Get.to(
                              //       () => const FullScreenVideoPlayer(),
                              //   binding: BindingsBuilder(() {
                              //     Get.put(DemoVideoController());
                              //   }),
                              // );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.pink.shade50,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.play_circle_fill_rounded,
                                    color: Colors.red,
                                    size: 35,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        AppCustomTextWidget(
                                          text: hasVideo
                                              ? wrapTextByWords(demoClass!.demoVideo!.name, 2)
                                              : wrapTextByWords(
                                            demoClass?.message ?? "Demo class video not uploaded",
                                            5,
                                          ),
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: AppColors.text,
                                        ),
                                        const SizedBox(height: 4),
                                        if (hasVideo && demoClass?.demoVideo != null)
                                          AppCustomTextWidget(
                                            text: demoClass?.demoVideo!.size ?? "",
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.text,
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
                                text: profile?.email ?? "-",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: "+91 ${profile?.phone ?? "-"}",
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.text,
                              ),
                              const SizedBox(height: 5),
                              AppCustomTextWidget(
                                text: "${address?.city ?? "-"}, ${address?.state ?? "-"} - ${address?.pincode ?? "-"}",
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


                    // Contact Information
                    // Container(
                    //   margin: const EdgeInsets.symmetric(horizontal: 18),
                    //   padding: const EdgeInsets.only(top: 12, bottom: 17),
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(15),
                    //     color: AppColors.whiteColor,
                    //     border: Border.all(color: AppColors.border),
                    //   ),
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       const Padding(
                    //         padding: EdgeInsets.symmetric(horizontal: 15),
                    //         child: AppCustomTextWidget(
                    //           text: AppStrings.contactinformation,
                    //           fontSize: 18,
                    //           fontWeight: FontWeight.w500,
                    //           color: AppColors.heading,
                    //         ),
                    //       ),
                    //       const SizedBox(height: 8),
                    //       Padding(
                    //         padding: const EdgeInsets.symmetric(horizontal: 25),
                    //         child: Column(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: [
                    //             AppCustomTextWidget(
                    //               text: profile?.email ?? "-",
                    //               fontSize: 14,
                    //               fontWeight: FontWeight.w400,
                    //               color: AppColors.text,
                    //             ),
                    //             const SizedBox(height: 5),
                    //             AppCustomTextWidget(
                    //               text: "+91 ${profile?.phone ?? "-"}",
                    //               fontSize: 14,
                    //               fontWeight: FontWeight.w400,
                    //               color: AppColors.text,
                    //             ),
                    //             const SizedBox(height: 5),
                    //             AppCustomTextWidget(
                    //               text: "${address?.city ?? "-"}, ${address?.state ?? "-"} - ${address?.pincode ?? "-"}",
                    //               fontSize: 14,
                    //               fontWeight: FontWeight.w400,
                    //               color: AppColors.text,
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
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
                              text: "Work Experience",
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppColors.heading,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (workExperience.isNotEmpty)
                            ...workExperience.map((exp) {
                              final isFresher = exp.jobRole.toLowerCase() == 'fresher';

                              if (isFresher) {
                                return const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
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
                                  ),
                                );
                              }

                              final duration = controller.calculateDuration(exp);

                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        AppCustomTextWidget(
                                          text: exp.jobRole.isNotEmpty ? exp.jobRole : "-",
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
                                        text: "${exp.schoolName}, ${exp.location}".replaceAll(RegExp(r'^, |, $'), '').isEmpty
                                            ? "-"
                                            : "${exp.schoolName}, ${exp.location}".replaceAll(RegExp(r'^, |, $'), ''),
                                        fontSize: 14,
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10, top: 5),
                                      child: AppCustomTextWidget(
                                        text: (exp.fromMonth.isEmpty) && (exp.fromYear == 0)
                                            ? "-"
                                            : "${exp.fromMonth} ${exp.fromYear} - ${exp.isPresent == 1 ? "Present" : "${exp.toMonth} ${exp.toYear}"}".trim(),
                                        fontSize: 14,
                                        color: AppColors.text,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    if (exp.description.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(left: 10, top: 5),
                                        child: AppCustomTextWidget(
                                          text: exp.description,
                                          fontSize: 14,
                                          color: AppColors.text,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            }).toList()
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
                                  ? "${edu.degree}${edu.specialization.isNotEmpty ? " - ${edu.specialization}" : ""}"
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
                                  ? "${teaching.degree}${teaching.specialization.isNotEmpty ? " - ${teaching.specialization}" : ""}"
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
                                    const AppCustomTextWidget(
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
                                    const AppCustomTextWidget(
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
                                if (p?.languagesProficiency != null &&
                                    p!.languagesProficiency!.isNotEmpty)
                                  ...p.languagesProficiency!
                                      .map((lang) => _buildLanguageItem(lang.language, lang.proficiency))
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
                              final url = profile?.resumePath;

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
                                          text: profile?.resumeName?.split('/').last ?? "Resume",
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: AppColors.text,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                        const SizedBox(height: 4),
                                        AppCustomTextWidget(
                                          text: profile?.resumeSize ?? " - ",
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

                    // Resume
                    // Container(
                    //   margin: const EdgeInsets.symmetric(horizontal: 18),
                    //   padding: const EdgeInsets.only(top: 12, bottom: 17),
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(15),
                    //     color: AppColors.whiteColor,
                    //     border: Border.all(color: AppColors.border),
                    //   ),
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       const Padding(
                    //         padding: EdgeInsets.symmetric(horizontal: 15),
                    //         child: AppCustomTextWidget(
                    //           text: AppStrings.resume,
                    //           fontSize: 18,
                    //           fontWeight: FontWeight.w500,
                    //           color: AppColors.heading,
                    //         ),
                    //       ),
                    //       const SizedBox(height: 8),
                    //       GestureDetector(
                    //         onTap: () {
                    //           final url = profile?.resumePath;
                    //
                    //           if (url?.isNotEmpty == true) {
                    //             Get.toNamed(
                    //               AppRoutes.pdfviewer,
                    //               arguments: {"url": url!},
                    //             );
                    //           } else {
                    //             showStyledErrorSnackBar("Resume not uploaded");
                    //           }
                    //         },
                    //         child: Container(
                    //           margin: const EdgeInsets.symmetric(horizontal: 15),
                    //           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    //           decoration: BoxDecoration(
                    //             color: const Color(0xFFFFF2F2),
                    //             borderRadius: BorderRadius.circular(12),
                    //             border: Border.all(color: AppColors.border),
                    //           ),
                    //           child: Row(
                    //             children: [
                    //               Image.asset(
                    //                 AppIcons.pdfIcon,
                    //                 width: 36,
                    //                 height: 36,
                    //               ),
                    //               const SizedBox(width: 12),
                    //               Expanded(
                    //                 child: Column(
                    //                   crossAxisAlignment: CrossAxisAlignment.start,
                    //                   children: [
                    //                     AppCustomTextWidget(
                    //                       text: profile?.resumeName?.split('/').last ?? "Resume",
                    //                       fontWeight: FontWeight.w500,
                    //                       fontSize: 15,
                    //                       color: AppColors.text,
                    //                       overflow: TextOverflow.ellipsis,
                    //                       maxLines: 1,
                    //                     ),
                    //                     const SizedBox(height: 4),
                    //                     AppCustomTextWidget(
                    //                       text: profile?.resumeSize ?? " - ",
                    //                       fontSize: 12,
                    //                       color: AppColors.text,
                    //                       fontWeight: FontWeight.w500,
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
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
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15),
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
                                    'videoURL': firstDemoVideo.url, // ✅ FIXED
                                    'videoType': 'intro',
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

            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// Not Interested Button
                      ///
                      ///  Expanded(
                      //                   child: Obx(() {
                      //                     final controller = Get.find<AllApplicantsDetailController>();
                      //                     return AppCustomElevatedButtonWidget(
                      //                       buttonName: controller.isLoading.value
                      //                           ? "Please wait..."
                      //                           : AppStrings.notselected,
                      //                       onPressed: controller.isLoading.value
                      //                           ? null
                      //                           : () => controller.notseletedrequestDemo(),
                      //                       backgroundColor: AppColors.whiteColor,
                      //                       textColor: AppColors.text,
                      //                     );
                      //                   }),
                      //                 ),


                      Expanded(
                        child: Obx(() {

                          final isDisabled = controller.isInterviewScheduled.value;
                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              isDisabled ? Colors.grey.shade300 : AppColors
                                  .background,
                              side: BorderSide(
                                color: isDisabled ? Colors.grey : AppColors
                                    .border,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                            ),

                            // 🔒 Freeze click when scheduled
                            onPressed: isDisabled
                                ? null
                                : () => controller.notseletedrequestDemo(),

                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: AppCustomTextWidget(
                                text: AppStrings.notInterested,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: isDisabled
                                    ? Colors.grey.shade600
                                    : AppColors.black,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          );
                        }),
                      ),

                const SizedBox(width: 10),

                      /// Schedule Interview Button
                      Expanded(
                        child: Obx(() {
                          // Check if interview is already scheduled
                          if (controller.isInterviewScheduled.value) {
                            return AppCustomElevatedButtonWidget(
                              buttonName: "Already Scheduled",
                              onPressed: () {
                                showStyledErrorSnackBar(
                                  controller.interviewStatusMessage ?? "Interview already scheduled",
                                );
                              },
                              backgroundColor: Colors.grey,
                            );
                          }
                          return AppCustomElevatedButtonWidget(
                          buttonName: AppStrings.scheduleInterview,
                          onPressed: () {
                            showDialog(
                              context: Get.context!,
                              barrierDismissible: true,
                              useSafeArea: true,

                              builder: (BuildContext context) {
                                //  Prevent font scaling differences
                                final mq = MediaQuery.of(context);
                                return MediaQuery(
                                  data: mq.copyWith(textScaleFactor: 1.0),
                                  child: AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    backgroundColor: AppColors.whiteColor,
                                    titlePadding: const EdgeInsets.only(
                                      top: 16,
                                    ),
                                    title: Center(
                                      child: AppCustomTextWidget(
                                        text: AppStrings.scheduleInterview,
                                        color: AppColors.primary,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    content: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxHeight: mq.size.height * 0.6,
                                        minWidth: mq.size.width * 0.85,
                                      ),
                                      child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        padding: const EdgeInsets.only(
                                          right: 12,
                                          top: 8,
                                          bottom: 8,
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            /// Date
                                            AppCustomTextWidget(
                                              text: AppStrings.selectDate,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                              showStar: true,
                                            ),
                                            const SizedBox(height: 6),
                                            GestureDetector(
                                              onTap: () =>
                                                  controller.pickDate(context),
                                              child: AbsorbPointer(
                                                child: AppCustomTextFieldWidget(
                                                  textController:
                                                  controller.dateController,
                                                  focusNode:
                                                  controller.dateFocus,
                                                  suffixIcon: const Icon(
                                                    Icons.calendar_today,
                                                    size: 20,
                                                    color: Colors.grey,
                                                  ),
                                                  capitalization:
                                                  TextCapitalization.words,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 15),

                                            /// Time
                                            AppCustomTextWidget(
                                              text: AppStrings.selectTime,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                              showStar: true,
                                            ),
                                            const SizedBox(height: 6),
                                            GestureDetector(
                                              onTap: () =>
                                                  controller.pickTime(context),
                                              child: AbsorbPointer(
                                                child: AppCustomTextFieldWidget(
                                                  textController:
                                                  controller.timeController,
                                                  focusNode:
                                                  controller.timeFocus,
                                                  capitalization:
                                                  TextCapitalization
                                                      .sentences,
                                                  suffixIcon: const Icon(
                                                    Icons.access_time,
                                                    size: 20,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 15),

                                            /// Mode
                                            AppCustomTextWidget(
                                              text: AppStrings.modeOfInterview,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                              showStar: true,
                                            ),
                                            const SizedBox(height: 6),
                                            Obx(
                                                  () => Container(
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(10),
                                                  border: Border.all(color: AppColors.border,),
                                                  color: AppColors.whiteColor,
                                                ),
                                                padding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                ),
                                                child: DropdownButtonHideUnderline(
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                    controller
                                                        .selectedMode
                                                        .value
                                                        .isEmpty
                                                        ? null
                                                        : controller
                                                        .selectedMode
                                                        .value,

                                                    icon: const Icon(
                                                      Icons.arrow_drop_down,
                                                    ),
                                                    items:
                                                    [
                                                      AppStrings.online,
                                                      AppStrings
                                                          .inPerson,
                                                    ]
                                                        .map(
                                                          (
                                                          mode,
                                                          ) => DropdownMenuItem<String>(
                                                        value: mode,
                                                        child: Text(
                                                          mode,
                                                          style: TextStyle(
                                                            fontFamily:
                                                            AppFonts
                                                                .urbanist,
                                                            fontWeight:
                                                            FontWeight
                                                                .w500,
                                                            fontSize:
                                                            16,
                                                            color:
                                                            AppColors
                                                                .text,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                        .toList(),

                                                    onChanged: (value) {
                                                      if (value != null) {
                                                        controller
                                                            .selectedMode
                                                            .value =
                                                            value; //  updates observable
                                                      }
                                                    },
                                                    dropdownColor:
                                                    AppColors.whiteColor,
                                                    menuMaxHeight: 200,
                                                    alignment:
                                                    Alignment.centerLeft,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            const SizedBox(height: 15),

                                            /// Conditional fields based on mode
                                            Obx(() {
                                              final isOnline = controller.selectedMode.value == "Online";
                                              final isInPerson = controller.selectedMode.value == "In Person";

                                              return Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  // Online: Show meeting link field
                                                  if (isOnline) ...[
                                                    AppCustomTextWidget(
                                                      text: "Meeting Link",
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 15,
                                                      showStar: true,
                                                    ),
                                                    const SizedBox(height: 6),
                                                    AppCustomTextFieldWidget(
                                                      textController: controller.linkController,
                                                      focusNode: controller.linkFocus,
                                                      capitalization: TextCapitalization.none,
                                                      // hintText: "Enter meeting link",
                                                    ),
                                                  ],

                                                  // In Person: Show address and contact details
                                                  if (isInPerson) ...[
                                                    AppCustomTextWidget(
                                                      text: "Interview Address",
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 15,
                                                      showStar: true,
                                                    ),
                                                    const SizedBox(height: 6),
                                                    AppCustomTextFieldWidget(
                                                      textController: controller.linkController,
                                                      focusNode: controller.linkFocus,
                                                      capitalization: TextCapitalization.sentences,
                                                      // hintText: "Enter interview address",
                                                    ),
                                                    const SizedBox(height: 15),

                                                    AppCustomTextWidget(
                                                      text: "Google Maps Link",
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 15,
                                                      showStar: true,
                                                    ),
                                                    const SizedBox(height: 6),
                                                    AppCustomTextFieldWidget(
                                                      textController: controller.googleMapsLinkController,
                                                      focusNode: controller.googleMapsLinkFocus,
                                                      capitalization: TextCapitalization.none,

                                                      // hintText: "Enter Google Maps link",
                                                    ),
                                                    const SizedBox(height: 15),

                                                    AppCustomTextWidget(
                                                      text: "Contact Person Name",
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 15,
                                                      showStar: true,
                                                    ),
                                                    const SizedBox(height: 6),
                                                    AppCustomTextFieldWidget(
                                                      textController: controller.contactPersonNameController,
                                                      focusNode: controller.contactPersonNameFocus,
                                                      capitalization: TextCapitalization.words,
                                                      // hintText: "Enter contact person name",
                                                    ),
                                                    const SizedBox(height: 15),

                                                    AppCustomTextWidget(
                                                      text: "Contact Person Phone",
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 15,
                                                      showStar: true,
                                                    ),
                                                    const SizedBox(height: 6),
                                                    AppCustomTextFieldWidget(
                                                      textController: controller.contactPersonPhoneController,
                                                      focusNode: controller.contactPersonPhoneFocus,
                                                      capitalization: TextCapitalization.none,
                                                      keyboardType: TextInputType.phone,
                                                      // hintText: "Enter contact person phone",
                                                    ),
                                                  ],
                                                ],
                                              );
                                            }),
                                            const SizedBox(height: 25),

                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor:
                                                      AppColors.background,
                                                      side: BorderSide(
                                                        color: AppColors.border,
                                                      ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                      ),
                                                      elevation: 0,
                                                      padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 8,
                                                      ),
                                                    ),
                                                    onPressed:
                                                    controller.cancel,
                                                    child: FittedBox(
                                                      fit: BoxFit.scaleDown,
                                                      child:
                                                      AppCustomTextWidget(
                                                        text: AppStrings
                                                            .cancelLast,
                                                        fontSize: 16,
                                                        fontWeight:
                                                        FontWeight.w500,
                                                        color:
                                                        AppColors.black,
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),

                                                Expanded(
                                                  child: Obx(() {
                                                    return AppCustomElevatedButtonWidget(
                                                      buttonName:
                                                      controller
                                                          .isLoading
                                                          .value
                                                          ? "Please wait..."
                                                          : AppStrings.schedule,
                                                      onPressed:
                                                      controller
                                                          .isLoading
                                                          .value
                                                          ? null
                                                          : () async {
                                                        await controller.scheduleInterview();
                                                      },
                                                    );
                                                  }),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );

      }),
    );
  }
}





class FullScreenVideoPlayer extends GetView<DemoVideoController> {
  const FullScreenVideoPlayer({super.key});

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final videoController = controller.videoPlayerController;

    return WillPopScope(
      onWillPop: () async {
        if (controller.isInitialized.value) {
          videoController.pause();
          controller.isPlaying.value = false;
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Obx(() {
            // Show loader until video is initialized
            if (!controller.isInitialized.value ||
                !videoController.value.isInitialized) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            // Once initialized, show the stable video player
            return _VideoPlayerBody(
              controller: controller,
              videoController: videoController,
              formatDuration: formatDuration,
            );
          }),
        ),
      ),
    );
  }
}

/// Separate widget to prevent VideoPlayer from rebuilding on state changes
class _VideoPlayerBody extends StatelessWidget {
  final DemoVideoController controller;
  final VideoPlayerController videoController;
  final String Function(Duration) formatDuration;

  const _VideoPlayerBody({
    required this.controller,
    required this.videoController,
    required this.formatDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ✅ VideoPlayer is now OUTSIDE of Obx - won't rebuild on state changes
        Positioned.fill(
          child: GestureDetector(
            onTap: controller.toggleControls,
            child: AspectRatio(
              aspectRatio: videoController.value.aspectRatio,
              child: VideoPlayer(videoController),
            ),
          ),
        ),

        // ✅ Only controls are wrapped in Obx - VideoPlayer stays stable
        Obx(() => controller.showControls.value
            ? _buildControls(context)
            : const SizedBox.shrink()),
      ],
    );
  }

  Widget _buildControls(BuildContext context) {
    return Stack(
      children: [
        // Close button
        Positioned(
          top: 16,
          left: 16,
          child: IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 30),
            onPressed: () {
              videoController.pause();
              controller.isPlaying.value = false;
              Get.back();
            },
          ),
        ),

        // Mute/unmute button
        Positioned(
          top: 16,
          right: 16,
          child: Obx(() => IconButton(
            icon: Icon(
              controller.isMuted.value ? Icons.volume_off : Icons.volume_up,
              color: Colors.white,
              size: 30,
            ),
            onPressed: controller.toggleMute,
          )),
        ),

        // Bottom controls
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            color: Colors.black.withOpacity(0.45),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Slider + time - uses ValueListenableBuilder for smooth updates
                ValueListenableBuilder<VideoPlayerValue>(
                  valueListenable: videoController,
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        Text(
                          formatDuration(value.position),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        Expanded(
                          child: Slider(
                            min: 0,
                            max: value.duration.inMilliseconds.toDouble(),
                            value: value.position.inMilliseconds
                                .toDouble()
                                .clamp(0, value.duration.inMilliseconds.toDouble()),
                            onChanged: (val) {
                              videoController.seekTo(Duration(milliseconds: val.toInt()));
                            },
                            activeColor: AppColors.primary,
                            inactiveColor: Colors.white24,
                          ),
                        ),
                        Text(
                          formatDuration(value.duration),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    );
                  },
                ),

                // Play/pause + forward/back
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.replay_10, color: Colors.white, size: 36),
                      onPressed: controller.seekBackward,
                    ),
                    Obx(() => IconButton(
                      icon: Icon(
                        controller.isPlaying.value
                            ? Icons.pause_circle
                            : Icons.play_circle,
                        color: Colors.white,
                        size: 60,
                      ),
                      onPressed: controller.togglePlayPause,
                    )),
                    IconButton(
                      icon: const Icon(Icons.forward_10, color: Colors.white, size: 36),
                      onPressed: controller.seekForward,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}





