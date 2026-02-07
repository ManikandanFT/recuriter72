import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

import '../controller/job_details_controller.dart';

// class JobDetailBinding  extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut((){
//       return JobDetailController();
//     });
//   }
// }

class JobDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobDetailController>(
          () => JobDetailController(),
      fenix: true, // 🔥 THIS IS THE KEY
    );
  }
}
