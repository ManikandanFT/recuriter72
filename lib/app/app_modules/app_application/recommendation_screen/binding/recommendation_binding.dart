import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/recommendation_screen/controller/recommendation_controller.dart';


class RecommendationBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<RecommendationController>(() => RecommendationController());
  }

}