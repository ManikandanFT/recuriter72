import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';

// class SplashScreenView extends GetView<SplashScreenController> {
//   const SplashScreenView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder(
//       init: SplashScreenController(),
//       builder: (splashScreenController) {
//         return Scaffold(
//           backgroundColor: AppColors.primary,
//           body: Center(
//             child: Image.asset(AppImages.splashpng,width: 500,
//               height: 500,
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
//



class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: SplashScreenController(),
      builder: (splashScreenController) {
        return Scaffold(
          backgroundColor: AppColors.whiteColor,
          body:   Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  AppImages.splashpng,
                  width: MediaQuery.of(context).size.width * 0.6,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}




