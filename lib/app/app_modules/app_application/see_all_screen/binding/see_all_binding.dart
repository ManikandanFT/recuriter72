import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/see_all_screen/controller/see_all_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class SeeAllBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut((){
      return SeeAllController();
    });
  }
}
