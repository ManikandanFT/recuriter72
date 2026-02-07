import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_widgets/app_custom_text_widget/app_custom_text_widget.dart';

import '../../app_exports/app_exports.dart';
  //import 'dart:ui';

Future<T?> showImageConfirmDialog<T>({
  required BuildContext context,
  String? title,
  required String message,
  Widget? image,
  String primaryText = 'Logout',
  VoidCallback? onPrimary,
  String secondaryText = 'Cancel',
  VoidCallback? onSecondary,
  bool barrierDismissible = true,
  bool isLoading = false,
  bool isFromLogout = false,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    //barrierColor: Colors.black.withOpacity(0.2),
    builder: (_) {
     // return BackdropFilter(
       //   filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),

      child:
      return Dialog(
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth:
                MediaQuery.of(context).size.width * 0.9, // ✅ real control now
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (image != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: double.infinity,
                      child: FittedBox(fit: BoxFit.cover, child: image),
                    ),
                  ),
                if (image != null) const SizedBox(height: 12),
                if (title != null) ...[
                  AppCustomTextWidget(
                    text: title,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.visible,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 8),
                ],
                AppCustomTextWidget(
                  text: message,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.text,
                  maxLines: 6,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    // Cancel button
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.whiteColor,
                          side: BorderSide(color: AppColors.border),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ), // smaller padding
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          onSecondary?.call();
                        },
                        child: AppCustomTextWidget(
                          text: secondaryText,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Primary button
                    Expanded(
                      child: isLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            )
                          : ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                side: BorderSide(color: AppColors.border),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ), // smaller padding
                              ),
                              onPressed: () {
                                Navigator.of(context).pop();
                                onPrimary?.call();
                              },
                              child: AppCustomTextWidget(
                                text: primaryText,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.whiteColor,
                                textAlign: TextAlign.center,
                              ),
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      //),
      );
    },
  );
}
