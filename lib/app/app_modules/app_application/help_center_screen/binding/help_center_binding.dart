import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

import 'package:talent_force_recruiter/app/app_modules/app_application/help_center_screen/controller/help_center_controller.dart';


class HelpCenterBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<HelpCenterController>((){
      return HelpCenterController();
    }
    );
  }
}
