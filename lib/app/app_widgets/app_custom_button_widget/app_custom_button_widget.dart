import 'package:flutter/material.dart';
import '../../app_exports/app_exports.dart';

class AppCustomElevatedButtonWidget extends StatelessWidget {
  final String buttonName;
  final void Function()? onPressed;
  final Color backgroundColor;
  final Color? textColor;
  final double textSize;

  final bool isDisabled;  // 👈 NEW
  final bool showLoader;  // 👈 NEW


  const AppCustomElevatedButtonWidget({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.backgroundColor = AppColors.primary,
    this.textColor,
    this.textSize = 14,

    this.isDisabled = false,   // 👈 NEW
    this.showLoader = false,   // 👈 NEW
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(35),
          ),
        ),
        onPressed: (isDisabled || showLoader) ? null : onPressed,
        child: FittedBox(
          fit: BoxFit.scaleDown,

        child: Text(
          buttonName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: AppFonts.urbanist,
            color: textColor ?? AppColors.background, // 👈
            fontSize: textSize,
          ),
        ),
        ),
      ),
    );
  }
}

/*import 'package:flutter/material.dart';
import '../../app_exports/app_exports.dart';

class AppCustomElevatedButtonWidget extends StatelessWidget {
  final String buttonName;
  final void Function()? onPressed;
  final Color backgroundColor;
  final double textSize;

  const AppCustomElevatedButtonWidget({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.backgroundColor = AppColors.primary,
    this.textSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15), // ✅ nice spacing
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: onPressed,
          child: Text(
            buttonName,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: AppFonts.urbanist,
              color: AppColors.background,
              fontSize: textSize,
            ),
          ),
        ),
      ),
    );
  }
}*/
