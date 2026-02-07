import 'package:get/get.dart';
import '../controller/selected_detail_controller.dart';

class SelectedDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SelectedDetailController());
  }
}