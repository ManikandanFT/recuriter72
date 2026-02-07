import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/fill_your_profile_screen/controller/fill_your_profile_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class FillYourProfileBinding extends Bindings {
  @override
  void dependencies() {
   Get.lazyPut(() => FillYourProfileController());
  }
}
