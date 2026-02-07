import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/demo_video_screen/controller/demo_video_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';


class DemoVideoBinding extends Bindings {
  @override
  void dependencies() {
    // Use lazyPut with fenix to ensure fresh controller instance each time
    // This prevents state pollution between notification and UI navigation
    Get.lazyPut(
      () => DemoVideoController(),
      fenix: true, // Auto-recreate when accessed after being deleted
    );

    // ApplicantInformationController only if not already registered
    if (!Get.isRegistered<ApplicantInformationController>()) {
      Get.lazyPut(() => ApplicantInformationController());
    }
  }
}

// class DemoVideoBinding extends Bindings {
//   @override
//   void dependencies() {
//     if (!Get.isRegistered<ApplicantInformationController>()) {
//       Get.put(ApplicantInformationController());
//     }
//
//     Get.put(DemoVideoController());
//   }
// }

//
// class ApplicantInformationBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.put(ApplicantInformationController());
//     Get.put(DemoVideoController());
//   }
// }
