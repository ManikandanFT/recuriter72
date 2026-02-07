import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:talent_force_recruiter/app/app_utils/screen_capture_protection/screen_capture_protection_service.dart';


class PdfViewerScreenController extends GetxController
    with ScreenCaptureProtectionMixin {
  var isLoading = true.obs; // start with true (loading)
  var resumeURL = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Enable screen capture protection for resume viewing
    enableScreenCaptureProtection();
    _loadPdfUrl();
  }

  void _loadPdfUrl() async {
    try {
      isLoading.value = true; // show loading

      var arguments = Get.arguments;
      if (arguments != null) {
        print("Arguments received: $arguments");
        resumeURL.value = arguments["url"] ?? '';
      }

    } finally {
      // once URL is set, hide loading
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // Disable screen capture protection when leaving the screen
    disableScreenCaptureProtection();
    super.onClose();
  }
}
