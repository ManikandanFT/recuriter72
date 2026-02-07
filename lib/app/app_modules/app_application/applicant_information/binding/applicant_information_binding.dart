import 'package:get/get.dart';
import '../controller/applicant_information_controller.dart';

class ApplicantInformationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ApplicantInformationController());
  }
}