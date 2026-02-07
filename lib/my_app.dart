import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'app/app_routes/app_pages/app_pages.dart';
import 'app/app_routes/app_routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "HireEzee",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),

        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: AppColors.green,      // 👉 DEFAULT LOADER COLOR
          circularTrackColor: Colors.black12, // optional
        ),
      ),

      supportedLocales: const [
        Locale('en', ''), // ✅ supports English only (add more if needed)
      ],
      // initialRoute:
      getPages: AppPages.pages,
      // initialRoute: AppRoutes.dashBoardScreen,
    );
  }
}
