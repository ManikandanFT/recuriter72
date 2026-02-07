import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/profile_screen/controller/profile_screen_controller.dart';
import 'package:talent_force_recruiter/app/app_routes/app_routes/app_routes.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class ProfileScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileScreenController()
    );
  }

}
