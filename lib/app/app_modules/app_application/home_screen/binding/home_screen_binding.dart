import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

import 'package:talent_force_recruiter/app/app_modules/app_application/home_screen/controller/home_screen_controller.dart';

class HomeScreenBinding  extends Bindings{
  @override
  void dependencies() {

    Get.put<HomeScreenController>(HomeScreenController(), permanent: true);
    Get.lazyPut(() => HomeScreenController(), fenix: true);

    // Get.put<HomeScreenController>(HomeScreenController(), permanent: true);
  // Get.lazyPut((){
  //   return HomeScreenController();
  // });

  }
  // void dependencies() {
  // Get.lazyPut((){
  //   return HomeScreenController();
  // });
  // }
}