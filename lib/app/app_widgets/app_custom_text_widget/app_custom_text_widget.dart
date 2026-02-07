import 'package:flutter/cupertino.dart';

import '../../app_exports/app_exports.dart';

class AppCustomTextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final TextAlign? textAlign;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final Color? color;
  final bool showStar;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? textLineHeight;
 // final double? underlineSpacing;

  const AppCustomTextWidget({
    super.key,
    required this.text,
    required this.fontSize,
    required this.fontWeight,
    this.textAlign,
    this.color,
    this.showStar = false,
    this.maxLines,
    this.overflow,
    this.textLineHeight,
    this.decoration,
    this.decorationColor,
   // this.underlineSpacing,
  });

  @override
  Widget build(BuildContext context) {
   return
      Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: text,
            style: TextStyle(
              color: color ?? AppColors.text,
              fontSize: fontSize,
              fontFamily: AppFonts.urbanist,
              fontWeight: fontWeight,
              height: textLineHeight,
              decoration: decoration,


            ),
          ),
          if (showStar)
            TextSpan(
              text: '*',
              style: TextStyle(
                color: AppColors.text, // Use your AppColor.errorColor here
                fontSize: fontSize,
                fontFamily: AppFonts.urbanist,
                fontWeight: fontWeight,
              ),
            ),
        ],
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.ellipsis,
      softWrap: true,



      );




  }
}
