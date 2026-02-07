import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/dashboard/controller/dashboard_controller.dart';
import '../../../../app_exports/app_exports.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() {
      return DashboardController();


    });
  }
}
