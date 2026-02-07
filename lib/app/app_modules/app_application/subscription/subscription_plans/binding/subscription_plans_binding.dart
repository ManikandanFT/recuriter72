import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_routes/app_routes/app_routes.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/subscription/subscription_plans/controller/subscription_plans_controller.dart';


class SubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubscriptionController>(() => SubscriptionController());
  }
}

