
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_loader_widget/app_custom_loader_widget.dart';

class PdfViewerScreenView extends GetView<PdfViewerScreenController> {
  const PdfViewerScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: PdfViewerScreenController(),
      builder: (pdfViewerScreenController) {
        return Scaffold(
          appBar: AppCustomAppbarWidget(
            title: AppStrings.resume,
            showBackButton: true,
            onBackTap: () {
              Get.back();
            },
          ),
          backgroundColor: AppColors.lightBackgroundColor,
          body: Stack(
            children: [
              Container(
                color: AppColors.lightBackgroundColor,
                // 👈 your custom violet bg
                child: SfPdfViewer.network(
                    pdfViewerScreenController.resumeURL.value,
                ),
              ),
              Obx(
                () => pdfViewerScreenController.isLoading.value
                    ? customLoaderWidget()
                    : SizedBox.shrink(),
              ),
            ],
          ),
        );
      },
    );
  }
}
