import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../controller/repost_job_controller.dart';

class RepostjobScreenBinding  extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut((){
      return RepostJobController();
    });
  }
}