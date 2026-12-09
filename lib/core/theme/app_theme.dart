import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import '../utils/app_spacing.dart';

abstract final class AppTheme {
  static ThemeData light() {
    const colorScheme = ColorScheme.light(
      primary: AppColors.primaryTeal,
      onPrimary: Colors.white,
      primaryContainer: AppColors.softTealTint,
      onPrimaryContainer: AppColors.deepInk,
      secondary: AppColors.primaryTeal,
      onSecondary: Colors.white,
      surface: AppColors.lightSurface,
      onSurface: AppColors.deepInk,
      error: AppColors.errorRed,
      onError: Colors.white,
      outline: AppColors.lightBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightBackground,
        foregroundColor: AppColors.deepInk,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.deepInk,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppSpacing(),
        NoticeSemanticColors(
          unreadCardBg: AppColors.lightSurface,
          readCardBg: AppColors.lightReadSurface,
          unreadBorder: AppColors.lightUnreadBorder,
          readBorder: AppColors.lightBorder,
          unreadTitle: AppColors.deepInk,
          readTitle: AppColors.lightReadText,
          subtitleText: AppColors.lightSecondaryText,
          bodyText: AppColors.deepInk,
          unreadIconBg: AppColors.softTealTint,
          readIconBg: AppColors.lightSkeletonBase,
          unreadIconFg: AppColors.primaryTeal,
          readIconFg: AppColors.lightReadText,
          skeletonBase: AppColors.lightSkeletonBase,
          skeletonHighlight: AppColors.lightSkeletonHighlight,
          errorTint: AppColors.lightErrorTint,
          snackbarBg: AppColors.deepInk,
          snackbarFg: Colors.white,
        ),
      ],
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.primaryTealDark,
      onPrimary: AppColors.deepInk,
      primaryContainer: AppColors.darkSoftTealTint,
      onPrimaryContainer: AppColors.darkPrimaryText,
      secondary: AppColors.primaryTealDark,
      onSecondary: AppColors.deepInk,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkPrimaryText,
      error: AppColors.errorRed,
      onError: Colors.white,
      outline: AppColors.darkBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkPrimaryText,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.darkSoftTealTint,
        contentTextStyle: const TextStyle(
          color: AppColors.darkPrimaryText,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppSpacing(),
        NoticeSemanticColors(
          unreadCardBg: AppColors.darkUnreadSurface,
          readCardBg: AppColors.darkReadSurface,
          unreadBorder: AppColors.darkUnreadBorder,
          readBorder: AppColors.darkBorder,
          unreadTitle: AppColors.darkPrimaryText,
          readTitle: AppColors.darkReadText,
          subtitleText: AppColors.darkSecondaryText,
          bodyText: AppColors.darkPrimaryText,
          unreadIconBg: AppColors.darkSoftTealTint,
          readIconBg: AppColors.darkSurface,
          unreadIconFg: AppColors.primaryTealDark,
          readIconFg: AppColors.darkReadText,
          skeletonBase: AppColors.darkSkeletonBase,
          skeletonHighlight: AppColors.darkSkeletonHighlight,
          errorTint: AppColors.darkErrorTint,
          snackbarBg: AppColors.darkSoftTealTint,
          snackbarFg: AppColors.darkPrimaryText,
        ),
      ],
    );
  }
}
