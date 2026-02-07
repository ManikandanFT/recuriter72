import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/manage_subscription/controller/manage_subscription_controller.dart';


class ManageSubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManageSubscriptionController>(() => ManageSubscriptionController());
  }
}

