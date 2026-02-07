import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import '../../app_exports/app_exports.dart';

class AppCustomDropdownWidget extends StatelessWidget {
  final String hintText;
  final List<String> items;
  final String? selectedValue;
  final Function(String?) onChanged;

  const AppCustomDropdownWidget({
    super.key,
    required this.hintText,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final containerWidth = constraints.maxWidth;
          return DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              hint: Text(
                hintText,
                style: TextStyle(
                  fontFamily: AppFonts.urbanist,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: AppColors.text.withOpacity(0.5),
                ),
              ),
              // value: (selectedValue?.isEmpty ?? true) ? null : selectedValue,
              value: (items.contains(selectedValue)) ? selectedValue : null,
          items: items
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: TextStyle(
                          fontFamily: AppFonts.urbanist,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
              buttonStyleData: ButtonStyleData(
                height: 50,
                width: containerWidth,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                  color: AppColors.whiteColor,
                ),
              ),
              dropdownStyleData: DropdownStyleData(
                maxHeight: 200,
                width: containerWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                  color: AppColors.whiteColor,
                ),

                offset: const Offset(0, 0),
                scrollbarTheme: ScrollbarThemeData(
                  thickness: WidgetStateProperty.all(0),
                  thumbVisibility: WidgetStateProperty.all(false),
                  trackVisibility: WidgetStateProperty.all(false),
                ),
              ),

              iconStyleData: const IconStyleData(
                icon: Icon(Icons.arrow_drop_down),
              ),
            ),
          );
        },
      ),
    );
  }
}
