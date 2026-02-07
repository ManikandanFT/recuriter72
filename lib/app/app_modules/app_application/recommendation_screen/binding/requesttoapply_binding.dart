import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../controller/requesttoapply_controller.dart';


class RequesttoapplyBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<RequesttoapplyController>(() => RequesttoapplyController());
  }

}