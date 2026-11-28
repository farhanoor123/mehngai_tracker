import 'package:flutter/services.dart';

/// Pakistani mobile number ko "300 1234567" shakal deta hai.
/// Shuru ka 0 ya 92 khud hata deta hai, aur 10 digit se zyada nahi likhne deta.
class PkPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var d = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (d.startsWith('92') && d.length > 10) d = d.substring(2);
    if (d.startsWith('0')) d = d.substring(1);
    if (d.length > 10) d = d.substring(0, 10);
    final text = d.length > 3 ? '${d.substring(0, 3)} ${d.substring(3)}' : d;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
