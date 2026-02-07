import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../controller/pdf_viewer_screen_controller.dart';

class PdfViewerScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() {
      return PdfViewerScreenController();
    });
  }
}
