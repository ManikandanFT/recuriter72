import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:talent_force_recruiter/app/app_utils/app_colors/app_colors.dart';
import 'package:talent_force_recruiter/app/app_utils/app_fonts/app_fonts.dart';
import 'package:talent_force_recruiter/app/app_utils/app_screenUtil/app_screenUtil.dart';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';


class AppCustomSearchbarWidget extends StatelessWidget {
  final TextEditingController textController;
  final FocusNode focusNode;
  final bool readOnly;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final Color? fillColor;
  final List<TextInputFormatter>? inputFormatters;
  final String hintText; // 👈 added
  final TextCapitalization capitalization;


  const AppCustomSearchbarWidget({
    super.key,
    required this.textController,
    required this.focusNode,
    required this.capitalization,
    this.readOnly = false,
    this.obscureText = false,
    this.keyboardType,
    this.suffixIcon,
    this.onTap,
    this.onChanged,
    this.fillColor,
    this.inputFormatters,
    this.hintText = "Search", // 👈 default fallback
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.primary,
          selectionColor: AppColors.primary.withOpacity(0.3),
          selectionHandleColor: AppColors.primary,
        ),
      ),
      child: Container(
        height: 40,
        margin: const EdgeInsets.symmetric(horizontal: 15),
        width: screenUtil.width(context: context),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: fillColor ?? AppColors.whiteColor,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextFormField(
          obscureText: obscureText,
          controller: textController,
          textCapitalization: capitalization,
          textInputAction: TextInputAction.next,
          focusNode: focusNode,
          readOnly: readOnly,
          autocorrect: true,
          enableSuggestions: true,
          keyboardType: keyboardType,
          cursorColor: AppColors.primary,
          cursorHeight: 22,
          onTap: readOnly ? onTap : null,
          onChanged: onChanged,
          inputFormatters: inputFormatters,
          style: TextStyle(
            fontFamily: AppFonts.urbanist,
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: AppColors.text,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            // 👈 dynamic hint text
            hintStyle: TextStyle(
              color: AppColors.text.withOpacity(0.5),
              fontFamily: AppFonts.urbanist,
              fontSize: 16,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 10, right: 5),
              // reduce spacing
              child: Icon(Icons.search, color: AppColors.border, size: 23),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            // contentPadding: const EdgeInsets.symmetric(
            //   horizontal: 10,
            //   vertical: 10,
            // ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.border),
            ),
            suffixIcon: suffixIcon,
            fillColor: fillColor ?? AppColors.whiteColor,
            filled: true,
            counterText: '',
          ),
        ),
      ),
    );
  }
}
