import 'package:material_ui/material_ui.dart';

/// Shared application constants for asset paths, storage keys, and mock API defaults.
abstract final class AppConstants {
  static const String translationsPath = 'assets/translations';
  static const String mockNoticesAssetPath = 'assets/mock/notices.json';
  static const String readFlagsStorageKey = 'notice_101_read_flags_v1';
  static const String mockBaseUrl = 'https://mock.10minuteschool.local';

  // Brief requirement: 5-second delay so skeleton placeholders remain visible.
  static const Duration mockLoadDelay = Duration(seconds: 5);
  static const Duration mockSaveDelay = Duration(milliseconds: 550);

  static const Locale englishLocale = Locale('en');
  static const Locale banglaLocale = Locale('bn');
  static const List<Locale> supportedLocales = <Locale>[
    englishLocale,
    banglaLocale,
  ];
}
