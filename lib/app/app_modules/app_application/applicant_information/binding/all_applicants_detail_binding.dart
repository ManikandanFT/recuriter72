import 'package:get/get.dart';
import '../controller/all_applicants_detail_controller.dart';

class AllApplicantsDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AllApplicantsDetailController());
  }
}