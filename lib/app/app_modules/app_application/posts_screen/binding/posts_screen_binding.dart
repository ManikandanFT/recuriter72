import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/posts_screen/controller/posts_screen_controller.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

class PostsScreenBinding  extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut((){
      return PostsScreenController();
    });
  }
}