import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/search_job_post_screen/controller/search_job_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class SearchJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() {
      return SearchJobController();
    });
  }
}
