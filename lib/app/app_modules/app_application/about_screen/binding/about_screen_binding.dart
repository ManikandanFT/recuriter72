import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/about_screen/controller/about_screen_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class AboutScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AboutScreenController>(
          () => AboutScreenController(),
    );
  }
}