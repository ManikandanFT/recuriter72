import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/terms_and_conditions_screen/controller/terms_and_conditions_controller.dart';

class TermsAndConditionsBinding extends Bindings {
  @override
  void dependencies() {
    return Get.lazyPut(() {
      return TermsAndConditionController();
    });
  }
}
