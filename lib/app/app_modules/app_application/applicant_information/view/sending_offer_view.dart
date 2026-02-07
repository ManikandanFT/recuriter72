import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
import '../../../../app_exports/app_exports.dart';
import '../../../../app_widgets/app_custom_snackbar_widget/app_custom_snackbar_widget.dart';

class SendOfferDialog extends StatefulWidget {
  const SendOfferDialog({super.key});

  @override
  State<SendOfferDialog> createState() => _SendOfferDialogState();
}

class _SendOfferDialogState extends State<SendOfferDialog> {

  final controller = Get.find<InterviewDetailController>();

  File? selectedFile;

  Future<void> pickPdfFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'], // 👈 Only PDF allowed
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        selectedFile = File(result.files.single.path!);
      });
    } else {
      CustomSnackBarWidget.showError("Please select a valid PDF file");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      backgroundColor: AppColors.whiteColor,
      child: Container(
        width: size.width * 0.9,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: AppCustomTextWidget(
                text: AppStrings.sendoffer,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.green,
              ),
            ),
            const SizedBox(height: 20),

            AppCustomTextWidget(
              text: AppStrings.position,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              showStar: true,
            ),
            const SizedBox(height: 8),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: AppCustomTextFieldWidget(
                textController: controller.positionController,
                focusNode: controller.positionFocus,
                capitalization: TextCapitalization.sentences,
              ),
            ),


            const SizedBox(height: 18),

            AppCustomTextWidget(
              text: AppStrings.offerletter,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.text,
              showStar: true,
            ),
            const SizedBox(height: 8),

            GestureDetector(
              onTap: pickPdfFile,
              child: Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.whiteColor,
                ),
                child: Center(
                  child: selectedFile == null
                      ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                       AppIcons.clouduploadIcon,
                        width: 45,
                        color: AppColors.text.withOpacity(0.6),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Upload Offer Letter (PDF)",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.text.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  )
                      : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppIcons.pdfIcon, // 👈 use your pdf icon here
                        width: 36,
                        height: 36,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        selectedFile!.path.split('/').last,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.text,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: AppCustomElevatedButtonWidget(
                    buttonName: AppStrings.cancelLast,
                    backgroundColor: AppColors.whiteColor,
                    textColor: AppColors.text,
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Obx(() {
                    final controller = Get.find<InterviewDetailController>();

                    return AppCustomElevatedButtonWidget(
                      buttonName: controller.isLoading.value
                          ? "Sending..."
                          : AppStrings.send,
                      backgroundColor: AppColors.green,
                      onPressed: controller.isLoading.value
                          ? null               // 🔒 Disable when loading
                          : () async {
                        // ======== FORM VALIDATION ===========
                        if (controller.positionController.text.trim().isEmpty) {
                          CustomSnackBarWidget.showError("Please enter a position");
                          return;
                        }
                        if (selectedFile == null) {
                          CustomSnackBarWidget.showInfo("Please upload a PDF file first");
                          return;
                        }

                        final ctrl = Get.find<InterviewDetailController>();

                        // ======== API CALL ===========
                        await ctrl.uploadOfferLetter(
                          applicationId: ctrl.candidate.applicationId,
                          position: controller.positionController.text.trim(),
                          pdfFile: selectedFile!,
                        );
                      },
                    );
                  }),
                ),

                // Expanded(
                //   child: AppCustomElevatedButtonWidget(
                //     buttonName: AppStrings.send,
                //     backgroundColor: AppColors.green,
                //
                //       onPressed: () async {
                //         // ======== FORM VALIDATION ===========
                //         if (controller.positionController.text.trim().isEmpty) {
                //           CustomSnackBarWidget.showError("Please enter a position");
                //           return;
                //         }
                //         if (selectedFile == null) {
                //           CustomSnackBarWidget.showInfo("Please upload a PDF file first");
                //           return;
                //         }
                //         // GET CONTROLLER
                //         final ctrl = Get.find<InterviewDetailController>();
                //
                //         // ======== DEBUG PRINTS HERE ===========
                //         print("===== DEBUG: OFFER LETTER DATA =====");
                //         print("Application ID: ${ctrl.candidate.applicationId}");
                //         print("Position Text: ${controller.positionController.text.trim()}");
                //         print("PDF File Name: ${selectedFile!.path.split('/').last}");
                //         print("PDF File Path: ${selectedFile!.path}");
                //         print("Controller check: $ctrl");
                //         print("====================================");
                //
                //         // ======== API CALL ===========
                //         await ctrl.uploadOfferLetter(
                //           applicationId: ctrl.candidate.applicationId,
                //           position: controller.positionController.text.trim(),
                //           pdfFile: selectedFile!,
                //         );
                //
                //       }
                //
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
