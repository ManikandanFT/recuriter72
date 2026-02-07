import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import '../../app_exports/app_exports.dart';

void showErrorSnackBar(String message) {
  Get.snackbar(
    '', // leave title empty, we will use titleText
    '',
    snackPosition: SnackPosition.TOP,
    backgroundColor: AppColors.whiteColor,
    borderColor: AppColors.border,
    borderWidth: 1,
    margin: const EdgeInsets.all(16),
    borderRadius: 12,
    duration: const Duration(seconds: 3),
    animationDuration: const Duration(milliseconds: 400),
    forwardAnimationCurve: Curves.easeOut,
    reverseAnimationCurve: Curves.easeIn,
    snackStyle: SnackStyle.FLOATING,
    icon: const Icon(Icons.error_outline, color: AppColors.primary),

    // Custom title with different color
    titleText: AppCustomTextWidget(
      text: "Error",
      color: Colors.black,
      fontSize: 15,
      fontWeight: FontWeight.w700,
    ),

    // Custom message with different color
    messageText: AppCustomTextWidget(
      text: message,
      color: AppColors.text,
      fontSize: 15,
      fontWeight: FontWeight.w500,
    ),
  );
}

class CustomSnackBarWidget {
  static void show({
    required String title,
    required String message,
    Color backgroundColor = Colors.black,
    Color textColor = Colors.white,
    Duration duration = const Duration(seconds: 3),
    SnackPosition snackPosition = SnackPosition.BOTTOM,
    double margin = 16,
    double borderRadius = 8,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: snackPosition,
      backgroundColor: backgroundColor,
      colorText: textColor,
      margin: EdgeInsets.all(margin),
      borderRadius: borderRadius,
      duration: duration,
      animationDuration: const Duration(milliseconds: 300),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOut,
      reverseAnimationCurve: Curves.easeIn,
    );
  }

  static void showError(String message) {
    show(
      title: "Error",
      message: message,
      backgroundColor: AppColors.red,
      textColor: AppColors.whiteColor,
      snackPosition: SnackPosition.TOP,
    );
  }

  static void showSuccess(String message) {
    show(
      title: "Success",
      message: message,
      backgroundColor: AppColors.primary,
      textColor: AppColors.whiteColor,
      snackPosition: SnackPosition.TOP,
    );
  }

  static void showInfo(String message) {
    show(
      title: "Info",
      message: message,
      backgroundColor: Colors.blue,
      textColor: AppColors.whiteColor,
      snackPosition: SnackPosition.TOP,
    );
  }
}



void showStyledErrorSnackBar(String message) {
  Get.snackbar(
    '',
    '',
    snackPosition: SnackPosition.TOP,
    backgroundColor: AppColors.whiteColor,
    borderColor: const Color(0xFFE5E5E5), // light grey
    borderWidth: 1,
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    borderRadius: 12,
    duration: const Duration(seconds: 3),
    animationDuration: const Duration(milliseconds: 400),
    forwardAnimationCurve: Curves.easeOut,
    reverseAnimationCurve: Curves.easeIn,
    snackStyle: SnackStyle.FLOATING,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

    // ✅ Custom layout
    titleText: Row(
      crossAxisAlignment: CrossAxisAlignment.center, // center align icon & text
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF00C853), width: 1.5),
          ),
          child: const Icon(
            Icons.info_outline,
            color: Color(0xFF00C853),
            size: 18,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppCustomTextWidget(
                text: "Error",
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              const SizedBox(height: 2),
              AppCustomTextWidget(
                text: message,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.text,
              ),
            ],
          ),
        ),
      ],
    ),

    messageText: const SizedBox.shrink(), // hides default text
  );
}