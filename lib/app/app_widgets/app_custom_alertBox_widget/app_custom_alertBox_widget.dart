// import 'package:flutter/material.dart';
// import 'package:talent_force_recruiter/app/app_utils/app_icons/app_icons.dart';
// import 'package:talent_force_recruiter/app/app_widgets/app_custom_button_widget/app_custom_button_widget.dart';
//
// import '../../app_exports/app_exports.dart';
//
// class AppCustomAlertBox {
//   static void show({
//     required BuildContext context,
//     String? imagePath,
//     String? title,
//     String? message,
//     String? buttonText,
//     required bool showButton,
//     VoidCallback? onButtonPressed,
//   }) {
//     showDialog(
//       context: context,
//       barrierDismissible: false, // user must tap button
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: AppColors.whiteColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           contentPadding: const EdgeInsets.all(20),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const SizedBox(height: 30),
//               Image.asset(AppIcons.tickIcon, height: 120),
//               const SizedBox(height: 20),
//               Text(
//                 title ?? "Congratulations!",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.w700,
//                   fontSize: 22,
//                   fontFamily: AppFonts.urbanist,
//                   color: AppColors.primary,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 message ?? "Your task has been completed successfully.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontWeight: FontWeight.normal,
//                   fontSize: 14,
//                   fontFamily: AppFonts.urbanist,
//                   color: AppColors.text,
//                 ),
//               ),
//               const SizedBox(height: 24),
//               showButton
//                   ? AppCustomElevatedButtonWidget(
//                       buttonName: buttonText ?? "Continue",
//                       onPressed: onButtonPressed,
//                       backgroundColor: AppColors.primary,
//                     )
//                   : SizedBox.shrink(),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }


import 'dart:ui'; // 👈 important for ImageFilter
import 'package:flutter/material.dart';
import '../../app_exports/app_exports.dart';
import '../../app_utils/app_icons/app_icons.dart';

class AppCustomAlertBox {
  static void show({
    required BuildContext context,
    String? imagePath,
    String? title,
    String? message,
    String? buttonText,
    required bool showButton,
    VoidCallback? onButtonPressed,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Dialog",
      barrierColor: Colors.black.withOpacity(0.2), // slight overlay
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, animation1, animation2) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), // 👈 blur strength
          child: Center(
            child: AlertDialog(
              backgroundColor: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              contentPadding: const EdgeInsets.all(20),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 30),
                  Image.asset(AppIcons.tickIcon, height: 120),
                  const SizedBox(height: 20),
                  Text(
                    title ?? "Congratulations!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                      fontFamily: AppFonts.urbanist,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    message ?? "Your task has been completed successfully.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                      fontFamily: AppFonts.urbanist,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (showButton)
                    AppCustomElevatedButtonWidget(
                      buttonName: buttonText ?? "Continue",
                      onPressed: onButtonPressed,
                      backgroundColor: AppColors.primary,
                    ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation1, animation2, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation1,
            curve: Curves.easeInOut,
          ),
          child: child,
        );
      },
    );
  }
}
