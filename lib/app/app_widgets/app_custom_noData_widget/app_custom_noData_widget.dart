import 'package:flutter/cupertino.dart';

import '../../app_exports/app_exports.dart';

class AppCustomNoDataWidget extends StatelessWidget {
  /// Optional image path, defaults to AppImages.noDataImage
  final String? imagePath;

  /// Optional message text
  final String? message;
  const AppCustomNoDataWidget({
    super.key,
    this.imagePath,
    this.message,
  });
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imagePath != null || AppImages.noDataImage.isNotEmpty)
              Image.asset(
                imagePath ?? AppImages.noDataImage,
                height: 200, // static height
                width: 200,  // static width
                fit: BoxFit.contain,
              ),
            if (message != null) const SizedBox(height: 16), // static spacing
            if (message != null)
              Text(
                message??"", // default message if not provided
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,                  // static font size
                  color: AppColors.text,         // static color
                  fontFamily: AppFonts.urbanist, // static font
                ),
              ),
          ],
        ),
      ),
    );
  }
}
