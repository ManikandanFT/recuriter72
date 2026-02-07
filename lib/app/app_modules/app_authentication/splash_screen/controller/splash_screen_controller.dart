import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../../../app_repositories/local/sharedPreferences_helper.dart';
import '../../../../app_repositories/firebase/crashlytics_service.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    CrashlyticsService.setScreen('SplashScreen');
    CrashlyticsService.log('SplashScreen initialized');
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      String? token = await sharedPreferencesHelper.getAccessToken();
      bool isLogin = await sharedPreferencesHelper.getIsLogin();
      bool isProfileCompleted = await sharedPreferencesHelper.getIsProfileCompleted();

      CrashlyticsService.log('Navigation check - Token: ${token != null && token.isNotEmpty ? "Present" : "Missing"}, isLogin: $isLogin, isProfileCompleted: $isProfileCompleted');

      if (token != null && token.isNotEmpty) {
        if (isProfileCompleted) {
          Get.offAllNamed(AppRoutes.dashBoardScreen);
        } else {
          Get.offAllNamed(AppRoutes.fillYourProfileScreen);
        }
      } else {
        Get.offAllNamed(AppRoutes.loginScreen);
      }
    } catch (e, stack) {
      CrashlyticsService.recordError(
        e,
        stack,
        reason: 'Error in SplashScreen navigation',
      );
      // Fallback to login screen on error
      Get.offAllNamed(AppRoutes.loginScreen);
    }

  }
}
