import 'package:material_ui/material_ui.dart';

/// Brand and semantic palette specified in the Notice 101 assessment brief:
/// `#0891B2` (Primary Teal), `#E6F6FA` (Calm Tint), `#0F2530` (Deep Ink), `#E5484D` (Error).
abstract final class AppColors {
  // Brief palette anchors
  static const Color primaryTeal = Color(0xFF0891B2);
  static const Color primaryTealDark = Color(0xFF22B8DA);
  static const Color softTealTint = Color(0xFFE6F6FA);
  static const Color deepInk = Color(0xFF0F2530);
  static const Color errorRed = Color(0xFFE5484D);

  // Light mode neutrals
  static const Color lightBackground = Color(0xFFF7FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightReadSurface = Color(0xFFF3F7F9);
  static const Color lightBorder = Color(0xFFDCE7EC);
  static const Color lightUnreadBorder = Color(0xFFB5E2EE);
  static const Color lightSecondaryText = Color(0xFF526875);
  static const Color lightReadText = Color(0xFF7B8E99);
  static const Color lightSkeletonBase = Color(0xFFE2ECF0);
  static const Color lightSkeletonHighlight = Color(0xFFF1F6F8);
  static const Color lightErrorTint = Color(0xFFFDECEC);

  // Dark mode neutrals (anchored around #0F2530)
  static const Color darkBackground = Color(0xFF0A1921);
  static const Color darkSurface = Color(0xFF0F2530);
  static const Color darkUnreadSurface = Color(0xFF132F3D);
  static const Color darkReadSurface = Color(0xFF0C1E27);
  static const Color darkSoftTealTint = Color(0xFF163B4A);
  static const Color darkBorder = Color(0xFF1F3B49);
  static const Color darkUnreadBorder = Color(0xFF1E6E85);
  static const Color darkPrimaryText = Color(0xFFF0F7FA);
  static const Color darkSecondaryText = Color(0xFF9BB3BF);
  static const Color darkReadText = Color(0xFF6B8592);
  static const Color darkSkeletonBase = Color(0xFF17313E);
  static const Color darkSkeletonHighlight = Color(0xFF214252);
  static const Color darkErrorTint = Color(0xFF3A1B20);
}
