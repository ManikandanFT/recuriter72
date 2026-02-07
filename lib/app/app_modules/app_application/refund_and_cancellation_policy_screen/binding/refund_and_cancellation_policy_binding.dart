import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/refund_and_cancellation_policy_screen/controller/refund_and_cancellation_policy_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class RefundAndCancellationPolicyBinding extends Bindings {
  @override
  void dependencies() {
     return Get.lazyPut(() {
      return RefundAndCancellationPolicyController();
    });
  }
}
