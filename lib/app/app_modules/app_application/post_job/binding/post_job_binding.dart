import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/post_job/controller/post_job_controller.dart';

class postjobBinding  extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut((){
      return PostjobController();
    });
  }
}