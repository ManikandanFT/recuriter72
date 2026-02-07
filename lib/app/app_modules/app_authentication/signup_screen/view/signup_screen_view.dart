import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_error_widget/app_custom_error_widget.dart';

class SignupScreenView extends GetView<SignupScreenController> {
  const SignupScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupScreenController>(
      init: SignupScreenController(),
      builder: (signupScreenController) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 100),

                    // Title
                    Center(
                      child: AppCustomTextWidget(
                        text: AppStrings.signUpYourAccount,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkGreyColor,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: AppCustomTextWidget(
                        text: AppStrings.enterYourDetailsToCreateANewAccount,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Full Name
                    AppCustomTextWidget(
                      text: AppStrings.fullName,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                      textAlign: TextAlign.start,
                      showStar: true,
                    ),
                    AppCustomTextFieldWidget(
                      textController:
                          signupScreenController.fullNameTextController,
                      focusNode: signupScreenController.fullNameFocusNode,
                      capitalization: TextCapitalization.words,
                    ),
                    AppCustomErrorWidget(
                      errorMsg: signupScreenController.fullNameErrorMsg,
                    ),
                    const SizedBox(height: 10),

                    // Email
                    AppCustomTextWidget(
                      text: AppStrings.emailAddress,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                      textAlign: TextAlign.start,
                      showStar: true,
                    ),
                    AppCustomTextFieldWidget(
                      textController:
                          signupScreenController.emailTextController,
                      focusNode: signupScreenController.emailFocusNode,
                      keyboardType: TextInputType.emailAddress,
                      capitalization: TextCapitalization.none,
                    ),
                    AppCustomErrorWidget(
                      errorMsg: signupScreenController.emailErrorMsg,
                    ),
                    const SizedBox(height: 10),

                    // Phone Number
                    AppCustomTextWidget(
                      text: AppStrings.phoneNumber,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                      textAlign: TextAlign.start,
                      showStar: true,
                    ),
                    AppCustomTextFieldWidget(
                      textController:
                          signupScreenController.phoneNumberTextController,
                      focusNode: signupScreenController.phoneNumberFocusNode,
                      capitalization: TextCapitalization.none,
                      keyboardType: TextInputType.phone,
                      readOnly: true,   // 🔒 cannot edit
                     // enabled: false,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                    ),
                    AppCustomErrorWidget(
                      errorMsg: signupScreenController.phoneNumberErrorMsg,
                    ),
                    const SizedBox(height: 10),

                    // Password
                    AppCustomTextWidget(
                      text: AppStrings.setPassword,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.text,
                      textAlign: TextAlign.start,
                      showStar: true,
                    ),
                    Obx(
                      () => AppCustomTextFieldWidget(
                        textController:
                            signupScreenController.setPasswordTextController,
                        focusNode: signupScreenController.setPasswordFocusNode,
                        capitalization: TextCapitalization.none,
                        obscureText:
                            !signupScreenController.isPassWordVisible.value,
                        suffixIcon: Material(
                          type: MaterialType.transparency,
                          child: IconButton(
                            splashRadius: 10,
                            constraints: const BoxConstraints(
                              minWidth: 30,
                              minHeight: 30,
                            ),
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              signupScreenController.isPassWordVisible.value =
                                  !signupScreenController
                                      .isPassWordVisible
                                      .value;
                            },
                            icon: Icon(
                              signupScreenController.isPassWordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.text,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                    AppCustomErrorWidget(
                      errorMsg: signupScreenController.setPasswordErrorMsg,
                    ),
                    const SizedBox(height: 20),

                    // Register Button
                    AppCustomElevatedButtonWidget(
                      buttonName: AppStrings.register,
                      onPressed: () {
                        Get.toNamed(AppRoutes.otpVerificationScreen);
                        // signupScreenController.registerButtonTapAction();
                      },
                    ),
                    const SizedBox(height: 40),
                    // Login Link
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppCustomTextWidget(
                            text: AppStrings.alreadyHaveAnAccount,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.loginScreen);
                            },
                            child: AppCustomTextWidget(
                              text: AppStrings.login,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
