import 'package:material_ui/material_ui.dart';

/// Palette from the Notice 101 assessment brief:
/// `#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`.
abstract final class AppColors {
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryLight = Color(0xFFE6F6FA);
  static const Color darkInk = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light mode
  static const Color lightBg = Color(0xFFF7FAFC);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFDCE7EC);
  static const Color lightMutedText = Color(0xFF5C727E);

  // Dark mode
  static const Color darkBg = Color(0xFF0A1921);
  static const Color darkCard = Color(0xFF0F2530);
  static const Color darkPrimaryLight = Color(0xFF163B4A);
  static const Color darkBorder = Color(0xFF203C4B);
  static const Color darkMutedText = Color(0xFF96AEB9);
}
