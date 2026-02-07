import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/applicants_screen/controller/applicants_screen_controller.dart';
import '../../../../app_exports/app_exports.dart';

class ApplicantsScreenBinding  extends Bindings{
  @override
  void dependencies() {
   Get.lazyPut((){
     return ApplicantsScreenController();
   });
  }
}