import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../../../app_exports/app_exports.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }

      return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: AppCustomElevatedButtonWidget(
              buttonName: AppStrings.continuee,
              onPressed: () {
                controller.continueButtonAction();
              },
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 100),
                Center(
                  child: AppCustomTextWidget(
                    text: AppStrings.otpVerification,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkGreyColor,
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: AppCustomTextWidget(
                    text: AppStrings.pleaseEnterTheOTPSendToYourRegisteredEmail,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.text,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                Pinput(
                  length: 4,
                  controller: controller.pinCodeTextController,
                  defaultPinTheme: PinTheme(
                    width: 60,
                    height: 60,
                    textStyle: const TextStyle(
                      fontSize: 20,
                      color: AppColors.darkGreyColor,
                      fontWeight: FontWeight.w600,
                      fontFamily: AppFonts.urbanist,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.whiteColor,
                      border: Border.all(color: AppColors.border),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  cursor: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 25,
                        width: 2,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 28.0),
                  child: AppCustomErrorWidget(
                    errorMsg: controller.isOTPErrorMsg,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppCustomTextWidget(
                        text: AppStrings.dintReceiveACode,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(width: 5),
                      Obx(() {
                        return GestureDetector(
                          onTap: controller.isResendOtpEnabled.value
                              ? controller.onResendTap
                              : null,
                          child: AppCustomTextWidget(
                            text: controller.isResendOtpEnabled.value
                                ? "Resend"
                                : "Resend in ${controller.resendOtpCounter.value}s",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                            textAlign: TextAlign.center,
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
