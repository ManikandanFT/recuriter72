import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/view_profile_screen/controller/view_profile_controller.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/controller/profile_screen_controller.dart';

//
// class ViewProfileBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut(() => ViewProfileController());
//     Get.find<ProfileScreenController>().fetchSchoolDetails();
//
//   }
// }
class ViewProfileBinding extends Bindings {
  @override
  void dependencies() {
    // ✅ Initialize both controllers properly
    Get.lazyPut(() => ViewProfileController(),fenix: true);
  //  Get.lazyPut(() => ProfileScreenController());

  }
}
