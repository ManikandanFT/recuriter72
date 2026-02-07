// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import '../../app_exports/app_exports.dart';
// class NoInternetDialog {
//   static void show() {
//     if (!(Get.isDialogOpen ?? false)) {
//       Get.dialog(
//         // Wrap the dialog in a BackdropFilter to create a blur/glass effect
//         BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
//           // Controls blur intensity
//           child: WillPopScope(
//             onWillPop: () async => false,
//             child: Dialog(
//               backgroundColor: Colors.white, // Slightly transparent
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 20,
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       AppStrings.noInternetConnection,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                         fontFamily: AppFonts.urbanist,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     const Icon(
//                       Icons.wifi_off,
//                       size: 80,
//                       color: AppColors.primary,
//                     ),
//                     const SizedBox(height: 20),
//                     const Text(
//                       AppStrings.yourCurrentlyOffline,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 16,
//                         color: Colors.black54,
//                         fontFamily: AppFonts.urbanist,
//                       ),
//                     ),
//                     const SizedBox(height: 24),
//                     SizedBox(
//                       width: double.infinity,
//                       child: AppCustomElevatedButtonWidget(
//                         buttonName: AppStrings.retry,
//                         onPressed: () async {
//                           bool hasInternet = await _checkInternet();
//                           if (hasInternet) {
//                             Get.back();
//                           }
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//         barrierDismissible: false,
//         barrierColor: Colors.black.withOpacity(
//           0.2,
//         ), // slightly transparent overlay
//       );
//     }
//   }
//
//   static void close() {
//     if (Get.isDialogOpen ?? false) {
//       Get.back();
//     }
//   }
//
//   static Future<bool> _checkInternet() async {
//     try {
//       var connectivityResult = await Connectivity().checkConnectivity();
//       if (connectivityResult == ConnectivityResult.none) return false;
//
//       final response = await http
//           .get(Uri.parse("https://www.google.com"))
//           .timeout(const Duration(seconds: 5));
//
//       return response.statusCode == 200;
//     } catch (_) {
//       return false;
//     }
//   }
// }


import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import '../../app_exports/app_exports.dart';

class NoInternetDialog {
  static RxBool isRetryLoading = false.obs;

  static void show() {
    if (!(Get.isDialogOpen ?? false)) {
      Get.dialog(
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: WillPopScope(
            onWillPop: () async => false,
            child: Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      AppStrings.noInternetConnection,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontFamily: AppFonts.urbanist,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Icon(Icons.wifi_off, size: 80, color: AppColors.primary),
                    const SizedBox(height: 20),
                    const Text(
                      AppStrings.yourCurrentlyOffline,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontFamily: AppFonts.urbanist,
                      ),
                    ),
                    const SizedBox(height: 24),
                Obx(() => Stack(
                  alignment: Alignment.center,
                  children: [
                    AppCustomElevatedButtonWidget(
                      buttonName: AppStrings.retry,
                      isDisabled: isRetryLoading.value,
                      backgroundColor:
                      isRetryLoading.value ? AppColors.green : AppColors.green, // ✅ green while loading
                      onPressed: () async {
                        isRetryLoading.value = true;
                        bool hasInternet = await _checkInternet();
                        if (hasInternet) {
                          isRetryLoading.value = false;
                          Get.back();
                        } else {
                          // keep checking until internet returns
                          while (!hasInternet) {
                            await Future.delayed(const Duration(seconds: 1));
                            hasInternet = await _checkInternet();
                          }
                          isRetryLoading.value = false;
                          Get.back();
                        }
                      },
                    ),
                    if (isRetryLoading.value)
                      const CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.white,
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(AppColors.primary),
                          ),
                        ),
                      ),
                  ],
                )),

                ],
                ),
              ),
            ),
          ),
        ),
        barrierDismissible: false,
        barrierColor: Colors.black.withOpacity(0.2),
      );
    }
  }

  static void close() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  static Future<bool> _checkInternet() async {
    try {
      var connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) return false;

      final response =
      await http.get(Uri.parse("https://www.google.com")).timeout(const Duration(seconds: 5));

      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
