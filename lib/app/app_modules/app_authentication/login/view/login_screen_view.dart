import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../app_exports/app_exports.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginScreenController>(
      init: LoginScreenController(),
      builder: (loginScreenController) {
        return Obx(() {
          // 👇 Show loader when API call is active
          if (loginScreenController.isLoading.value) {
            return const Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          // 👇 Main UI when not loading
          return PopScope(
            canPop: true,
            onPopInvoked: (didPop) {
              if (didPop) {
                SystemNavigator.pop();
              }
            },
            child: Scaffold(
              backgroundColor: AppColors.backgroundColor,
              bottomNavigationBar: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: AppCustomElevatedButtonWidget(
                    buttonName: AppStrings.continuee,
                    onPressed: () {
                      loginScreenController.validatePhoneNumber();
                    },
                  ),
                ),
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 100),
                      Center(
                        child: AppCustomTextWidget(
                          text: AppStrings.verifyYourPhoneNumber,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          textAlign: TextAlign.center,
                          color: AppColors.darkGreyColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: AppCustomTextWidget(
                          text: AppStrings.weHaveSendYouAnOneTimePassword,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // 🔹 Phone Number Field + Label
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              alignment: Alignment.center,
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.whiteColor,
                                border: Border.all(color: AppColors.border),
                              ),
                              child: AppCustomTextWidget(
                                text: AppStrings.number,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppCustomTextFieldWidget(
                                  textController: loginScreenController
                                      .mobileNumberTextController,
                                  focusNode: loginScreenController
                                      .mobileNumberFocusNode,
                                  capitalization: TextCapitalization.none,
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(10),
                                  ],
                                ),

                                // 🔹 Error message below text field
                                AppCustomErrorWidget(
                                  errorMsg: loginScreenController
                                      .mobileNumberErrorMsg.value.obs,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
