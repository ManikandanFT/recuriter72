import 'package:get/get.dart';
import '../controller/interview_detail_controller.dart';

class InterviewDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InterviewDetailController(), fenix: true);
  }
}