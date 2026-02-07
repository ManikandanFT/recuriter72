import 'dart:async';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/model/verify_otp_response_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_utils/api_constants/api_constants.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';
import '../../../../app_repositories/firebase/crashlytics_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


class OtpVerificationController extends GetxController {
  final TextEditingController pinCodeTextController = TextEditingController();

  final RxString isOTPErrorMsg = ''.obs;
  final int otpLength = 4;

  var resendOtpCounter = 30.obs;
  Timer? _resendOtpTimer;
  var isResendOtpEnabled = true.obs;
  var isLoading = false.obs;

  late String phoneNumber;
  late String deviceId;


  @override
  void onInit() {
    super.onInit();
    CrashlyticsService.setScreen('OtpVerificationScreen');
    CrashlyticsService.log('OtpVerificationScreen initialized');

    final args = Get.arguments;
    phoneNumber = args?['phone_number'] ?? '';

    startResendOtpTimer();
  }

  // 🔹 30-second countdown timer
  void startResendOtpTimer() {
    resendOtpCounter.value = 30;
    isResendOtpEnabled.value = false;

    _resendOtpTimer?.cancel();
    _resendOtpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendOtpCounter.value > 0) {
        resendOtpCounter.value--;
      } else {
        isResendOtpEnabled.value = true;
        timer.cancel();
      }
    });
  }

  // Resend OTP API
  Future<void> onResendTap() async {
    if (!isResendOtpEnabled.value) return;

    isLoading.value = true;
    CrashlyticsService.log('Resend OTP tapped');

    try {
      final result = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.onResendTapEndpont,
        credentials: {"phone_number": phoneNumber},
        successFromJson: (data) => VerifyOtpResponseModel.fromJson(data),
        errorFromJson: (data) => VerifyOtpResponseModel.error(data),
      );

      isLoading.value = false;

      if (result.status == "Success") {
        debugPrint("OTP Resent Successfully!");
        CrashlyticsService.log('OTP resent successfully');
        startResendOtpTimer();
      } else {
        CrashlyticsService.log('Resend OTP failed: ${result.message}');
        showStyledErrorSnackBar(result.message);
      }
    } on ApiException catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.onResendTapEndpont,
        error: e,
        stack: stack,
        phoneNumber: phoneNumber,
      );
      CustomSnackBarWidget.showError(e.message);
    } catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.recordError(e, stack, reason: 'Unexpected error in onResendTap');
      CustomSnackBarWidget.showError(e.toString());
    }
  }

  // 🔹 Validate OTP
  bool validateOtp() {
    String otp = pinCodeTextController.text.trim();

    if (otp.isEmpty) {
      isOTPErrorMsg.value = 'OTP cannot be empty';
      return false;
    } else if (otp.length < otpLength) {
      isOTPErrorMsg.value = 'OTP must be $otpLength digits';
      return false;
    }

    isOTPErrorMsg.value = '';
    return true;
  }

  Future<void> continueButtonAction() async {
    CrashlyticsService.log('Continue button tapped');
    if (validateOtp()) {
      String deviceId = await getDeviceId();
      await verifyOtpApi(phoneNumber, pinCodeTextController.text, deviceId);
    }
  }

  Future<String> getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    String deviceId = "unknown_device";

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        deviceId = androidInfo.id ?? androidInfo.fingerprint ?? "unknown_android";
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceId = iosInfo.identifierForVendor ?? "unknown_ios";
      } else {
        deviceId = "unsupported_platform";
      }
    } catch (e) {
      deviceId = "error_${e.toString()}";
    }

    // ✅ Print device details to console
    debugPrint("📱 Device ID: $deviceId");
    debugPrint("📱 Platform: ${Platform.operatingSystem}");

    return deviceId;
  }


  Future<void> verifyOtpApi(String phoneNumber, String otp, String deviceId) async {
    isLoading.value = true;
    CrashlyticsService.log('Verify OTP API called');
    String? fcmToken = await FirebaseMessaging.instance.getToken();

    try {
      final result = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.verifyOtpApiEndpoint,
        credentials: {
          "phone_number": phoneNumber,
          "otp": otp,
          "device_info": deviceId,
          "fcm_token": fcmToken ?? "",
        },
        successFromJson: (data) => VerifyOtpResponseModel.fromJson(data),
        errorFromJson: (data) => VerifyOtpResponseModel.error(data),
      );

      isLoading.value = false;

      if (result.status == "Success") {
        CrashlyticsService.log('OTP verified successfully');
        // Set user identifier for crash reports
        CrashlyticsService.setUserId(phoneNumber);
        bool isLogin = result.data?.isLogin ?? false;
        bool isProfileCompleted = result.data?.isSchoolDetailsCompleted ?? false;
        bool isTermsAccepted = result.data?.isTerms ?? false;

        // Save in SharedPrefs
        await sharedPreferencesHelper.setAccessToken(accessToken: result.token ?? "");
        await sharedPreferencesHelper.setIsLogin(isLogin: isLogin);
        await sharedPreferencesHelper.setIsProfileCompleted(isCompleted: isProfileCompleted);
        await sharedPreferencesHelper.setIsNewUser(isNewUser: false);
        await sharedPreferencesHelper.setIsTermsAccepted(isAccepted: isTermsAccepted);

        CrashlyticsService.log('User state: isLogin=$isLogin, isProfileCompleted=$isProfileCompleted');

        // Navigation Logic
        if (isProfileCompleted) {
          Get.offAllNamed(AppRoutes.dashBoardScreen);
        } else if (isLogin && !isProfileCompleted) {
          AppCustomAlertBox.show(
            message: AppStrings.yourAccountIsReadyToUse,
            context: Get.context!,
            showButton: true,
            onButtonPressed: () {
              Get.back();
              Get.offAllNamed(AppRoutes.fillYourProfileScreen,
                arguments: {'phone_number': phoneNumber},
              );
            },
          );
        } else if (!isLogin && !isProfileCompleted) {
          AppCustomAlertBox.show(
            message: AppStrings.yourAccountIsReadyToUse,
            context: Get.context!,
            showButton: true,
            onButtonPressed: () {
              Get.back();
              Get.offAllNamed(AppRoutes.fillYourProfileScreen,
                arguments: {'phone_number': phoneNumber},
              );
            },
          );
        } else {
          Get.offAllNamed(AppRoutes.loginScreen);
        }
      } else {
        CrashlyticsService.log('OTP verification failed: ${result.message}');
        showStyledErrorSnackBar(result.message);
      }
    } on NoInternetException catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.verifyOtpApiEndpoint,
        error: e,
        stack: stack,
        phoneNumber: phoneNumber,
      );
      showStyledErrorSnackBar("Please check your internet connection");
    } on ApiException catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.verifyOtpApiEndpoint,
        error: e,
        stack: stack,
        phoneNumber: phoneNumber,
      );
      showStyledErrorSnackBar(e.message);
    } catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.recordError(e, stack, reason: 'Unexpected error in verifyOtpApi');
      CustomSnackBarWidget.showError(e.toString());
    }
  }

  @override
  void onClose() {
    pinCodeTextController.dispose();
    _resendOtpTimer?.cancel();
    super.onClose();
  }

}
