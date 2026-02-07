import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_authentication/splash_screen/controller/splash_screen_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class SplashScreenBinding  extends Bindings{
  @override
  void dependencies() {
  Get.lazyPut(() => SplashScreenController());
  }
}