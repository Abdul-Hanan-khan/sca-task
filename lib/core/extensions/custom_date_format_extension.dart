import "package:intl/intl.dart";

// extension CustomDateFormat on String {
//   String toCustomDateFormat({required String requiredFormat}) {
//     final knownFormats = [
//       'dd-MM-yyyy',
//       'MM-dd-yyyy',
//       'yyyy-MM-dd',
//       'dd/MM/yyyy',
//       'MM/dd/yyyy',
//       'yyyy/MM/dd',
//       'dd MMM yyyy',
//       'yyyy-MM-ddTHH:mm:ss.SSSZ',
//       'yyyy-MM-ddTHH:mm:ssZ',
//     ];
//
//     for (final format in knownFormats) {
//       try {
//         final parsedDate = DateFormat(format).parse(this, true);
//         final localDate = parsedDate.toLocal();
//         return DateFormat(requiredFormat).format(localDate);
//       } catch (_) {
//         // Try next format
//       }
//     }
//
//     // If all formats fail, return original string
//     return this;
//   }
// }


extension CustomDateFormat on String {
  String toCustomDateFormat({required String requiredFormat}) {
    // First, try ISO format (DateTime.parse handles this well)
    try {
      final parsedIso = DateTime.parse(this);
      final localDate = parsedIso.toLocal();
      return DateFormat(requiredFormat).format(localDate);
    } catch (_) {
      // ignore and try custom formats below
    }

    // Fallback: Try known custom formats
    final knownFormats = [
      'dd-MM-yyyy',
      'MM-dd-yyyy',
      'yyyy-MM-dd',
      'dd/MM/yyyy',
      'MM/dd/yyyy',
      'yyyy/MM/dd',
      'dd MMM yyyy',
    ];

    for (final format in knownFormats) {
      try {
        final parsed = DateFormat(format).parse(this, true);
        final localDate = parsed.toLocal();
        return DateFormat(requiredFormat).format(localDate);
      } catch (_) {
        // try next
      }
    }

    // All failed: return original string
    return this;
  }
}


extension DateTimeFormatter on DateTime {
  String toCustomDateString({required String requiredFormat}) {
    try {
      return DateFormat(requiredFormat).format(this);
    } catch (e) {
      return toString(); // fallback to default DateTime string
    }
  }
}