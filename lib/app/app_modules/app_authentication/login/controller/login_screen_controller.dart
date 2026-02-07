import '../../../../app_exports/app_exports.dart';
import '../../../../app_repositories/model/send_otp_response_model.dart';
import '../../../../app_repositories/network/api_service/api_service.dart';
import '../../../../app_utils/api_constants/api_constants.dart';
import '../../../../app_utils/app_validations/app_validations.dart';
import 'package:talent_force_recruiter/app/app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/firebase/crashlytics_service.dart';

import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';

class LoginScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    CrashlyticsService.setScreen('LoginScreen');
    CrashlyticsService.log('LoginScreen initialized');
  }
  // ─────────────────────────────
  // Text Editing Controllers
  // ─────────────────────────────

  final mobileNumberTextController = TextEditingController();
  final mobileNumberFocusNode = FocusNode();
  var isLoading = false.obs;

  // ─────────────────────────────
  // Observable Variables
  // ─────────────────────────────
  var mobileNumberErrorMsg = ''.obs;

  // ─────────────────────────────
  // Validation Logic
  // ─────────────────────────────
  bool validatePhoneNumber() {

    String phone = mobileNumberTextController.text.trim();

    if (phone.isEmpty) {
      mobileNumberErrorMsg.value = AppStrings.enterYourPhoneNumber;
      return false;
    }

    bool isValid = appValidations.validatePhoneNumber(usaPhoneNumber: phone);

    if (!isValid) {
      mobileNumberErrorMsg.value = AppStrings.enterValidPhoneNumber;
      return false;
    }

    // Get.toNamed(AppRoutes.otpVerificationScreen);
    mobileNumberErrorMsg.value = '';

    sendOtpApi(phone); // // Clear error if valid
    return true;
  }

  Future<void> sendOtpApi(String phone) async {
    isLoading.value = true;
    CrashlyticsService.log('Send OTP API called');
    try {
      final result = await apiService.performAuthenticationPostRequest(
        endpoint: ApiConstants.sendotpapiEndpont,
        credentials: {"phone_number": phone},
        successFromJson: (data) => SendOtpResponseModel.fromJson(data),
        errorFromJson: (data) => SendOtpResponseModel.error(data),
      );
      isLoading.value = false;
      if (result.status == "Success") {
        debugPrint("OTP Sent Successfully!");
        CrashlyticsService.log('OTP sent successfully');

        await sharedPreferencesHelper.setPhoneNumber(
          phoneNumber: phone,
        );

        Get.toNamed(AppRoutes.otpVerificationScreen, arguments: {
          "recruiter_id": result.recruiterId,
          "phone_number": result.phoneNumber,
        });
      } else {
        CrashlyticsService.log('Send OTP failed: ${result.message}');
        showStyledErrorSnackBar(result.message);
      }
    } on NoInternetException catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.sendotpapiEndpont,
        error: e,
        stack: stack,
        phoneNumber: phone,
      );
      showStyledErrorSnackBar("Please check your internet connection");
    } on ApiException catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.sendotpapiEndpont,
        error: e,
        stack: stack,
        phoneNumber: phone,
      );
      showStyledErrorSnackBar(e.message);
    } catch (e, stack) {
      isLoading.value = false;
      CrashlyticsService.recordError(
        e,
        stack,
        reason: 'Unexpected error in sendOtpApi',
      );
      showStyledErrorSnackBar(e.toString());
    }
  }
  // ─────────────────────────────
  // Dispose controllers
  // ─────────────────────────────
  @override
  void onClose() {
    mobileNumberTextController.dispose();
    mobileNumberFocusNode.dispose();
    super.onClose();

    }



}

