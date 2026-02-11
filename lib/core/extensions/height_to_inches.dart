import 'package:intl/intl.dart';

extension FeetInchesToCM on String {
  String toCentimetersFormatted() {
    // Proper Dart string with escaped double quote
    final regex = RegExp("^([0-9]+)'\\s*([0-9]+)?\\\"?\$");

    final match = regex.firstMatch(this.trim());
    if (match != null) {
      final feet = int.parse(match.group(1)!);
      final inches = int.tryParse(match.group(2) ?? '0') ?? 0;

      final totalInches = (feet * 12) + inches;
      final cm = totalInches * 2.54;
      String value = NumberFormat("##0.00").format(cm);
      return value;
    } else {
      throw FormatException("Invalid format. Use format like 5'8\" (with escaped quote)");
    }
  }
}
