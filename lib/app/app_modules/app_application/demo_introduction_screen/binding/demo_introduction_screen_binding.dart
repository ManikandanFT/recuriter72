import 'package:get/get.dart';
import '../controller/demo_introduction_screen_controller.dart';
import '../../../../app_exports/app_exports.dart';



class DemoIntroductionScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() {
      return DemoIntroductionScreenController();
    });
  }
}
