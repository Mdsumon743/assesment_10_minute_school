abstract final class TimeFormatter {
  static const List<String> _bnDigits = <String>[
    '০',
    '১',
    '২',
    '৩',
    '৪',
    '৫',
    '৬',
    '৭',
    '৮',
    '৯',
  ];

  /// Converts an English integer/string into Bangla digits when `languageCode == 'bn'`.
  static String localizeDigits(String input, String languageCode) {
    if (languageCode != 'bn') return input;
    final buffer = StringBuffer();
    for (final codeUnit in input.codeUnits) {
      if (codeUnit >= 48 && codeUnit <= 57) {
        buffer.write(_bnDigits[codeUnit - 48]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  /// Formats `"HH:mm:ss"` (e.g. `"09:45:00"`, `"16:00:01"`) into a clean localized time label.
  static String formatPublishedTime(String rawTime, String languageCode) {
    final parts = rawTime.split(':');
    if (parts.length < 2) return localizeDigits(rawTime, languageCode);

    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null || minute == null) {
      return localizeDigits(rawTime, languageCode);
    }

    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final paddedMinute = minute.toString().padLeft(2, '0');

    if (languageCode == 'bn') {
      final period = _banglaDayPeriod(hour24);
      final digits = localizeDigits('$hour12:$paddedMinute', 'bn');
      return '$period $digits';
    }

    final suffix = hour24 >= 12 ? 'PM' : 'AM';
    return '$hour12:$paddedMinute $suffix';
  }

  static String _banglaDayPeriod(int hour24) {
    if (hour24 < 6) return 'ভোর';
    if (hour24 < 12) return 'সকাল';
    if (hour24 < 15) return 'দুপুর';
    if (hour24 < 18) return 'বিকাল';
    if (hour24 < 20) return 'সন্ধ্যা';
    return 'রাত';
  }
}
