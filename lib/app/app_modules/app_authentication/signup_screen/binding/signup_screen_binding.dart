import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_authentication/signup_screen/controller/signup_screen_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';


class SignupScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignupScreenController());
  }
}
