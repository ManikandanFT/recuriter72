import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_utils/app_validations/app_validations.dart';
import '../../../../app_repositories/firebase/crashlytics_service.dart';

class SignupScreenController extends GetxController {
  // Text Editing Controllers
  var fullNameTextController = TextEditingController();
  var emailTextController = TextEditingController();
  var phoneNumberTextController = TextEditingController();
  var setPasswordTextController = TextEditingController();

  // Focus Nodes
  var fullNameFocusNode = FocusNode();
  var emailFocusNode = FocusNode();
  var phoneNumberFocusNode = FocusNode();
  var setPasswordFocusNode = FocusNode();

  // Error Message Variables
  var fullNameErrorMsg = ''.obs;
  var emailErrorMsg = ''.obs;
  var phoneNumberErrorMsg = ''.obs;
  var setPasswordErrorMsg = ''.obs;

// Password Visibility Toggle
  var isPassWordVisible = false.obs;

  // ---------------- Validation Methods ----------------

  bool validateEmail(String email) {
    return appValidations.validateEmail(email: email);
  }

  bool validatePassword(String password) {
    return appValidations.validateStrongPassword(password: password);
  }

  bool validatePhone(String phone) {
    return appValidations.validatePhoneNumber(usaPhoneNumber: phone);
  }

  bool validateFullName(String name) {
    return name
        .trim()
        .isNotEmpty;
  }

  // ---------------- Button Action ----------------

  void registerButtonTapAction() {
    CrashlyticsService.log('Register button tapped');

    final fullName = fullNameTextController.text.trim();
    final email = emailTextController.text.trim();
    final phone = phoneNumberTextController.text.trim();
    final password = setPasswordTextController.text.trim();

    bool isFullNameValid = validateFullName(fullName);
    bool isEmailValid = validateEmail(email);
    bool isPhoneValid = validatePhone(phone);
    bool isPasswordValid = validatePassword(password);

    // Full Name validation
    if (fullName.isEmpty) {
      fullNameErrorMsg.value = AppStrings.enterYourFullName;
    } else {
      fullNameErrorMsg.value = '';
    }

    // Email validation
    if (email.isEmpty) {
      emailErrorMsg.value = AppStrings.enterYourEmail;
    } else if (!isEmailValid) {
      emailErrorMsg.value = AppStrings.enterValidEmail;
    } else {
      emailErrorMsg.value = '';
    }

    // Phone number validation
    if (phone.isEmpty) {
      phoneNumberErrorMsg.value = AppStrings.enterYourPhoneNumber;
    } else if (!isPhoneValid) {
      phoneNumberErrorMsg.value = AppStrings.enterValidPhoneNumber;
    } else {
      phoneNumberErrorMsg.value = '';
    }

    // Password validation
    if (password.isEmpty) {
      setPasswordErrorMsg.value = AppStrings.enterYourPassword;
    } else if (!isPasswordValid) {
      setPasswordErrorMsg.value = AppStrings.enterStrongPassword;
    } else {
      setPasswordErrorMsg.value = '';
    }

    // If all fields are valid → proceed
    if (isFullNameValid && isEmailValid && isPhoneValid && isPasswordValid) {
      CrashlyticsService.log('Signup validation passed');
      // TODO: Perform signup API call or navigation here
    } else {
      CrashlyticsService.log('Signup validation failed');
    }
  }

  // ---------------- Dispose ----------------


  @override
  void onInit() {
    super.onInit();
    CrashlyticsService.setScreen('SignupScreen');
    CrashlyticsService.log('SignupScreen initialized');

    final args = Get.arguments;

    if (args != null && args['phone_number'] != null) {
      phoneNumberTextController.text = args['phone_number'];
    }
  }


  @override
  void onClose() {
    fullNameTextController.dispose();
    emailTextController.dispose();
    phoneNumberTextController.dispose();
    setPasswordTextController.dispose();

    fullNameFocusNode.dispose();
    emailFocusNode.dispose();
    phoneNumberFocusNode.dispose();
    setPasswordFocusNode.dispose();
    super.onClose();
  }


}