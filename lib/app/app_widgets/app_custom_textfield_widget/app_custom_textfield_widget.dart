import 'package:flutter/material.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:flutter/services.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_utils/app_fonts/app_fonts.dart';
import 'package:talent_force_recruiter/app/app_utils/app_screenUtil/app_screenUtil.dart';
// import 'package:talent_force_recruiter/lib/app_exports/app_exports.dart';

class AppCustomTextFieldWidget extends StatelessWidget {
  final TextEditingController textController;
  final FocusNode focusNode;
  final bool readOnly;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final Color? fillColor;
  final bool isDisabled;
  final TextCapitalization capitalization;


  /// NEW: Optional input formatters (e.g., digits only, max length)
  final List<TextInputFormatter>? inputFormatters;

  final String? labelText;

  const AppCustomTextFieldWidget({
    super.key,
    required this.textController,
    required this.focusNode,
    this.readOnly = false,
    this.obscureText = false,
    this.keyboardType,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.fillColor,
    this.inputFormatters,
    this.labelText,
    this. isDisabled = false,
    required this.capitalization,

  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.primary,
          selectionColor: Color.fromRGBO(
            (AppColors.primary.r * 255).round(),
            (AppColors.primary.g * 255).round(),
            (AppColors.primary.b * 255).round(),
            0.3,
          ),
          selectionHandleColor: AppColors.primary,
        ),
      ),
      child: Container(
      //  height: 48,
        // margin: const EdgeInsets.symmetric(horizontal: 15),
        width: screenUtil.width(context: context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: fillColor ?? AppColors.whiteColor,
        ),
        // child:IgnorePointer(
        //   ignoring: isDisabled, //  disables all touch/selection

          child: TextFormField(
            enabled: !isDisabled, // <-- FIX
          obscureText: obscureText,
          controller: textController,
            focusNode: focusNode,
            textCapitalization: capitalization,
            textInputAction: TextInputAction.next,
            autocorrect: true,
            enableSuggestions: true,
            readOnly: readOnly,
          keyboardType: keyboardType,
          cursorColor: AppColors.primary,
          onTap: readOnly ? onTap : null,
          onChanged: onChanged,
          // 👇 Apply formatters if provided
          inputFormatters: inputFormatters,
          style: TextStyle(
            fontFamily: AppFonts.urbanist,
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: isDisabled
                ? Colors.grey // 👈 grey text when disabled
                : AppColors.darkGreyColor,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),


            // REMOVE BORDER WHEN DISABLED
            enabledBorder: isDisabled
                ? OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            )
                : OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.border),
            ),

            focusedBorder: isDisabled
                ? OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            )
                : OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.border),
            ),

            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            ),


            // enabledBorder: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(10),
            //   borderSide: BorderSide(color: AppColors.border),
            // ),
            // focusedBorder: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(10),
            //   borderSide: const BorderSide(color: AppColors.border),
            // ),
            suffixIcon: suffixIcon,
            counterText: '', // optional: hides counter

        ),
        ),
      ),
    );
  }
}
