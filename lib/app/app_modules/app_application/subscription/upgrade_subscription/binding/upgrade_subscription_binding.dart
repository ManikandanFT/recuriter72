import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/upgrade_subscription/controller/upgrade_subscription_controller.dart';


class UpgradeSubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpgradeSubscriptionController>(() => UpgradeSubscriptionController());
  }
}

