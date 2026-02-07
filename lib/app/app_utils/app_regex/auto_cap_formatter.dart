import 'package:flutter/services.dart';

/// Capitalizes the first letter of each word in real-time
class AutoCapWordsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    String text = newValue.text;

    // Capitalize first letter of every word
    text = text.replaceAllMapped(
      RegExp(r'(^\w|\s\w)'),
          (match) => match.group(0)!.toUpperCase(),
    );
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
