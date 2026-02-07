import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/privacy_policy_screen/controller/privacy_policy_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class PrivacyPolicyBinding extends Bindings {
  @override
  void dependencies() {
    return Get.lazyPut<PrivacyPolicyController>((){
      return PrivacyPolicyController();
    });
  }
}