import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../controller/repost_job_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:talent_force_recruiter/app/app_utils/app_regex/auto_cap_formatter.dart';


class RepostjobScreenView extends GetView<RepostJobController> {


  RepostjobScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<RepostJobController>(
      init: RepostJobController(),
      builder: (controller) {
        return
          Stack(
            children: [

              Scaffold(
                backgroundColor: AppColors.backgroundColor,
                appBar: const AppCustomAppbarWidget(
                  title: AppStrings.postJob,
                  showBackButton: true,
                ),
                body: SafeArea(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              AppCustomTextWidget(
                                text: AppStrings.jobRole,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),
                              AppCustomTextFieldWidget(
                                textController: controller.jobRoleController,
                                focusNode: controller.jobRoleFocus,
                                capitalization: TextCapitalization.words,
                                inputFormatters: [
                                  AutoCapWordsFormatter(),
                                ],
                              ),

                              AppCustomErrorWidget(errorMsg: controller.jobRoleErrorMsg.value.obs),
                              const SizedBox(height: 15),


                              AppCustomTextWidget(
                                text: AppStrings.subject,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),
                              AppCustomDropdownWidget(
                                hintText: AppStrings.selectSubject,
                                items: controller.subjectList,
                                selectedValue: controller.selectedSubject,
                                onChanged: (value) => controller.updateDropdown("subject", value),
                              ),
                              AppCustomErrorWidget(errorMsg: controller.subjectErrorMsg.value.obs),
                              const SizedBox(height: 15),


                              AppCustomTextWidget(
                                text: AppStrings.workType,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),
                              AppCustomDropdownWidget(
                                hintText: AppStrings.selectWorkType,
                                items: controller.workTypeList,
                                selectedValue: controller.selectedWorkType,
                                onChanged: (value) => controller.updateDropdown("workType", value),
                              ),
                              AppCustomErrorWidget(errorMsg: controller.workTypeErrorMsg.value.obs),
                              const SizedBox(height: 15),




                              // ===================== Experience =====================
                              AppCustomTextWidget(
                                text: AppStrings.experience,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),

                              Row(
                                children: [
                                  // ---------- MIN Experience ----------
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: Row(
                                        children: [
                                          AppCustomTextWidget(
                                            text: AppStrings.min,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.text,
                                          ),
                                          const SizedBox(width: 25),
                                          Expanded(
                                            child: TextField(
                                              controller: controller.minExpController,
                                              focusNode: controller.minExpFocus,
                                              keyboardType: TextInputType.number,
                                              cursorColor: AppColors.primary,
                                              inputFormatters: [
                                                FilteringTextInputFormatter.digitsOnly,
                                                LengthLimitingTextInputFormatter(2),
                                              ],
                                              decoration: const InputDecoration(
                                                isDense: true,
                                                border: InputBorder.none,
                                                // hintText: "0",
                                                hintStyle: TextStyle(
                                                  fontFamily: AppFonts.urbanist,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.heading,
                                                ),
                                              ),
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                fontFamily: AppFonts.urbanist,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.heading,
                                              ),
                                              onChanged: (val) => controller.expErrorMsg.value = '',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  // ---------- MAX Experience ----------
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: Row(
                                        children: [
                                          AppCustomTextWidget(
                                            text: AppStrings.max,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.text,
                                          ),
                                          const SizedBox(width: 25),
                                          Expanded(
                                            child: TextField(
                                              cursorColor: AppColors.primary,
                                              controller: controller.maxExpController,
                                              focusNode: controller.maxExpFocus,
                                              keyboardType: TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter.digitsOnly,
                                                LengthLimitingTextInputFormatter(2),
                                              ],
                                              decoration: const InputDecoration(
                                                isDense: true,
                                                border: InputBorder.none,
                                                // hintText: "10",
                                                hintStyle: TextStyle(
                                                  fontFamily: AppFonts.urbanist,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.heading,
                                                ),
                                              ),
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                fontFamily: AppFonts.urbanist,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.heading,
                                              ),
                                              onChanged: (val) => controller.expErrorMsg.value = '',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),
                              Obx(() {
                                return controller.expErrorMsg.value.isNotEmpty
                                    ? AppCustomErrorWidget(errorMsg: controller.expErrorMsg.value.obs)
                                    : const SizedBox();
                              }),
                              const SizedBox(height: 15),




                              AppCustomTextWidget(
                                text: AppStrings.compartmentLevel,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),
                              AppCustomDropdownWidget(
                                hintText: AppStrings.selectLevel,
                                items: controller.levelList,
                                selectedValue: controller.selectedLevel,
                                onChanged: (value) => controller.updateDropdown("level", value),
                              ),
                              AppCustomErrorWidget(errorMsg: controller.levelErrorMsg.value.obs),
                              const SizedBox(height: 15),


                              AppCustomTextWidget(
                                text: AppStrings.educationQualification,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),
                              AppCustomDropdownWidget(
                                hintText: AppStrings.selecteducationQualification,
                                items: controller.qualificationList,
                                selectedValue: controller.selectedQualification.toString(),
                                onChanged: (value) => controller.updateDropdown("qualification", value),
                              ),
                              AppCustomErrorWidget(errorMsg: controller.qualificationErrorMsg.value.obs),


                              const SizedBox(height: 15),
                              // ===================== Expected Salary =====================
                              AppCustomTextWidget(
                                text: AppStrings.expectedsalary,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),

                              Row(
                                children: [
                                  // ---------- MIN Salary ----------
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: Row(
                                        children: [
                                          AppCustomTextWidget(
                                            text: AppStrings.min,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.text,
                                          ),
                                          const SizedBox(width: 25),
                                          Expanded(
                                            child: TextField(
                                              controller: controller.minSalaryController,
                                              focusNode: controller.minSalaryFocus,
                                              keyboardType: TextInputType.number,
                                              cursorColor: AppColors.primary,
                                              inputFormatters: [CurrencyInputFormatter()],
                                              decoration: const InputDecoration(
                                                isDense: true,
                                                border: InputBorder.none,
                                                hintStyle: TextStyle(
                                                  fontFamily: AppFonts.urbanist,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.heading,
                                                ),
                                              ),
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                fontFamily: AppFonts.urbanist,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.heading,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  // ---------- MAX Salary ----------
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: Row(
                                        children: [
                                          AppCustomTextWidget(
                                            text: AppStrings.max,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.text,
                                          ),
                                          const SizedBox(width: 25),
                                          Expanded(
                                            child: TextField(
                                              controller: controller.maxSalaryController,
                                              focusNode: controller.maxSalaryFocus,
                                              keyboardType: TextInputType.number,
                                              cursorColor: AppColors.primary,
                                              inputFormatters: [CurrencyInputFormatter()],
                                              decoration: const InputDecoration(
                                                isDense: true,
                                                border: InputBorder.none,
                                                // hintText: "₹ 30,000",
                                                hintStyle: TextStyle(
                                                  fontFamily: AppFonts.urbanist,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.heading,
                                                ),
                                              ),
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                fontFamily: AppFonts.urbanist,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.heading,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 6),
                              Obx(() {
                                return controller.salaryErrorMsg.value.isNotEmpty
                                    ? AppCustomErrorWidget(errorMsg: controller.salaryErrorMsg.value.obs)
                                    : const SizedBox();
                              }),
                              const SizedBox(height: 15),




                              AppCustomTextWidget(
                                text: AppStrings.pincode,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                showStar: true,
                              ),
                              const SizedBox(height: 6),
                              AppCustomTextFieldWidget(
                                textController: controller.pincodeController,
                                focusNode: controller.pincodeFocus,
                                capitalization: TextCapitalization.none,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(6),
                                ],
                              ),
                              AppCustomErrorWidget(errorMsg: controller.pincodeErrorMsg.value.obs),
                              const SizedBox(height: 13),
                              Center(
                                child: AppCustomTextWidget(
                                  text: "This Job Post Expires in 30 Days",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),

                              const SizedBox(height: 20),
                              // AppCustomElevatedButtonWidget(
                              //   buttonName: AppStrings.repost,
                              //   onPressed: () => controller.submitRepostJob(context),
                              // ),

                              Obx(() {
                                return AppCustomElevatedButtonWidget(
                                  buttonName: controller.isReposting.value
                                      ? "Please wait..."
                                      : AppStrings.repost,
                                  isDisabled: controller.isReposting.value,
                                  showLoader: controller.isReposting.value,
                                  onPressed: controller.isReposting.value
                                      ? null
                                      : () {
                                    final args = Get.arguments;
                                    if (args != null && args['jobId'] != null) {
                                      controller.submitRepostJob(context, args['jobId']);
                                    } else {
                                      showStyledErrorSnackBar("Job ID not found!");
                                    }
                                  },
                                );
                              }),


                              // AppCustomElevatedButtonWidget(
                              //   buttonName: AppStrings.repost,
                              //   onPressed: () {
                              //     final args = Get.arguments;
                              //     if (args != null && args['jobId'] != null) {
                              //       controller.submitRepostJob(context, args['jobId']);
                              //     } else {
                              //       showStyledErrorSnackBar("Job ID not found!");
                              //     }
                              //   },
                              // ),

                              const SizedBox(height: 30),
                            ],
                          ),
                        ),
                      ),
                    ),
              ),
              Obx(() {
                if (!controller.isInitialLoading.value) {
                  return const SizedBox.shrink();
                }

                return Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                    child: Container(
                      color: Colors.black.withOpacity(0.15),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  ),
                );
              }),


            ],

          );

      },
    );
  }
}




class CurrencyInputFormatter extends TextInputFormatter {
  final NumberFormat _formatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹ ',
    decimalDigits: 0,
  );

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    if (newValue.text.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Keep only numbers
    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digitsOnly.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Format number in Indian style
    final formatted = _formatter.format(int.parse(digitsOnly));

    // Safely set cursor at end of text
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}