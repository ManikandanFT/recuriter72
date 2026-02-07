import 'package:get/get.dart';
import '../controller/not_selected_detail_controller.dart';

class NotSelectedDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotSelectedDetailController());
  }
}