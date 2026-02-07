import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../app_routes/app_routes/app_routes.dart';
import '../../app_utils/app_colors/app_colors.dart';
import '../../app_utils/app_fonts/app_fonts.dart';
import '../../app_utils/app_strings/app_strings.dart';
import '../app_custom_button_widget/app_custom_button_widget.dart';
import '../app_custom_text_widget/app_custom_text_widget.dart';
import '../../app_modules/app_application/profile_screen/controller/profile_screen_controller.dart';

class AppCustomSubscriptionWidget extends StatefulWidget {
  const AppCustomSubscriptionWidget({super.key});

  @override
  State<AppCustomSubscriptionWidget> createState() => _AppCustomSubscriptionWidgetState();
}

class _AppCustomSubscriptionWidgetState extends State<AppCustomSubscriptionWidget> {
  bool isEnterprise = false;

  // ✅ SUCCESS DIALOG - CONTROLLER ACCESS FIX
  void _showSuccessDialog() {
    final ProfileScreenController controller = Get.find<ProfileScreenController>();

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Success Icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 50,
                  ),
                ),

                const SizedBox(height: 20),

                // Title
                const AppCustomTextWidget(
                  text: "Subscription Activated!",
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                  color: AppColors.black,
                ),

                const SizedBox(height: 8),

                // Subtitle
                AppCustomTextWidget(
                  text: isEnterprise ? "Enterprise Plan" : "Pro Plan",
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  color: Colors.green,
                ),

                const SizedBox(height: 20),

                // Message
                const AppCustomTextWidget(
                  text: "Start exploring your premium features now.",
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                  color: AppColors.darkGreyColor,
                  maxLines: 2,
                ),

                const SizedBox(height: 30),

                // ✅ OK BUTTON - ACTIVATE SUBSCRIPTION
                SizedBox(
                  width: double.infinity,
                  child: AppCustomElevatedButtonWidget(
                    buttonName: "Get Started",
                    onPressed: () {
                      // 1️⃣ ACTIVATE SUBSCRIPTION
                      controller.activateSubscription();

                      // 2️⃣ CLOSE DIALOG
                      Get.back();

                      debugPrint("🎉 Subscription activated successfully!");
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.greenAccent.shade100,
              AppColors.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
            stops: const [0, 0.15],
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: screenHeight * 0.85,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ------------------ Top Row close icon ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.close, size: 22, color: AppColors.darkGreyColor),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ------------------ Title ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      isEnterprise ? AppStrings.enterpriseDesignedForLeadingSchools : AppStrings.proMadeForGrowingSchools,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkGreyColor,
                        overflow: TextOverflow.visible,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      isEnterprise ? AppStrings.enterpriseDesignedForLeadingSchoolsDes : AppStrings.proMadeForGrowingSchoolsDes,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.darkGreyColor,
                        overflow: TextOverflow.visible,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ------------------ Toggle Buttons ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: LayoutBuilder(builder: (context, constraints) {
                      final fullWidth = constraints.maxWidth;
                      final innerWidth = (fullWidth - 12) / 2;

                      return Container(
                        height: 42,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left: isEnterprise ? null : 3,
                              right: isEnterprise ? 3 : null,
                              top: 3,
                              bottom: 3,
                              child: Container(
                                width: innerWidth,
                                decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isEnterprise = false;
                                      });
                                    },
                                    child: const SizedBox(
                                      height: 44,
                                      child: Center(
                                        child: AppCustomTextWidget(
                                          text: AppStrings.pro,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isEnterprise = true;
                                      });
                                    },
                                    child: const SizedBox(
                                      height: 44,
                                      child: Center(
                                        child: AppCustomTextWidget(
                                          text: AppStrings.enterprise,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 25),

                  // ------------------ Feature List ------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _getFeatureList().map((e) => _benefitItem(e)).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ------------------ Price ------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isEnterprise ? "₹ 3,000" : "₹ 1000",
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                          fontFamily: AppFonts.montserrat,
                        ),
                      ),
                      const SizedBox(width: 3),
                      const AppCustomTextWidget(
                        text: "/ 6 month",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // ------------------ Subscribe Button - UPDATED ------------------
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: AppCustomElevatedButtonWidget(
                      buttonName: AppStrings.subscribe,
                      onPressed: () {
                        debugPrint("SUBSCRIBE BUTTON PRESSED");

                        // 1️⃣ Close current Subscription Dialog first
                        Get.back();

                        // 2️⃣ Then show success dialog after delay
                        Future.delayed(const Duration(milliseconds: 200), () {
                          _showSuccessDialog();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ------------------ Terms and Privacy ------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.termsAndConditionsScreen);
                            },
                            child: const AppCustomTextWidget(
                              text: AppStrings.termsOfService,
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 0),
                          Container(height: 1, width: 100, color: Colors.grey),
                        ],
                      ),
                      const Text("  ·  ", style: TextStyle(color: Colors.grey)),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.privacyPolicyScreen);
                            },
                            child: const AppCustomTextWidget(
                              text: AppStrings.privacyPolicy,
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 0),
                          Container(height: 1, width: 85, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _benefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check, color: AppColors.primary, size: 15),
          const SizedBox(width: 8),
          Expanded(
            child: AppCustomTextWidget(
              text: text,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }

  List<String> _getFeatureList() {
    if (isEnterprise) {
      return [
        AppStrings.unlimitedJobPosts,
        AppStrings.unlimitedApplicantProfileViews,
        AppStrings.requestDemoVideo,
        AppStrings.scheduleInterviews,
        AppStrings.sendOfferLetters,
        AppStrings.accessToApplicantContactInfoAndResume,
        AppStrings.aiBasedRecommendationsForMatchedCandidates,
      ];
    } else {
      return [
       // AppStrings.jobPostsPerMonth,
        AppStrings.viewUpTo30ApplicantProfilesPerPost,
        AppStrings.requestDemoVideo,
        AppStrings.scheduleInterviews,
        AppStrings.sendOfferLetters,
        AppStrings.accessToApplicantContactInfoAndResume,
      ];
    }
  }
}