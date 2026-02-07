import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/renew_subscription/controller/renew_subscription_controller.dart';


class RenewSubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RenewSubscriptionController>(() => RenewSubscriptionController());
  }
}

