import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Theme-driven spacing and radius scale so screens never hard-code layout magic numbers.
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xxs = 4.0,
    this.xs = 8.0,
    this.sm = 12.0,
    this.md = 16.0,
    this.lg = 20.0,
    this.xl = 24.0,
    this.xxl = 32.0,
    this.radiusSm = 10.0,
    this.radiusMd = 16.0,
    this.radiusPill = 999.0,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double radiusSm;
  final double radiusMd;
  final double radiusPill;

  @override
  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? radiusSm,
    double? radiusMd,
    double? radiusPill,
  }) {
    return AppSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusPill: radiusPill ?? this.radiusPill,
    );
  }

  @override
  AppSpacing lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      xxs: lerpDouble(xxs, other.xxs, t) ?? xxs,
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      xxl: lerpDouble(xxl, other.xxl, t) ?? xxl,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t) ?? radiusSm,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t) ?? radiusMd,
      radiusPill: lerpDouble(radiusPill, other.radiusPill, t) ?? radiusPill,
    );
  }
}

/// Semantic tokens for unread vs. read notice cards, skeletons, and alerts.
@immutable
class NoticeSemanticColors extends ThemeExtension<NoticeSemanticColors> {
  const NoticeSemanticColors({
    required this.unreadCardBg,
    required this.readCardBg,
    required this.unreadBorder,
    required this.readBorder,
    required this.unreadTitle,
    required this.readTitle,
    required this.subtitleText,
    required this.bodyText,
    required this.unreadIconBg,
    required this.readIconBg,
    required this.unreadIconFg,
    required this.readIconFg,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.errorTint,
    required this.snackbarBg,
    required this.snackbarFg,
  });

  final Color unreadCardBg;
  final Color readCardBg;
  final Color unreadBorder;
  final Color readBorder;
  final Color unreadTitle;
  final Color readTitle;
  final Color subtitleText;
  final Color bodyText;
  final Color unreadIconBg;
  final Color readIconBg;
  final Color unreadIconFg;
  final Color readIconFg;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color errorTint;
  final Color snackbarBg;
  final Color snackbarFg;

  @override
  NoticeSemanticColors copyWith({
    Color? unreadCardBg,
    Color? readCardBg,
    Color? unreadBorder,
    Color? readBorder,
    Color? unreadTitle,
    Color? readTitle,
    Color? subtitleText,
    Color? bodyText,
    Color? unreadIconBg,
    Color? readIconBg,
    Color? unreadIconFg,
    Color? readIconFg,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? errorTint,
    Color? snackbarBg,
    Color? snackbarFg,
  }) {
    return NoticeSemanticColors(
      unreadCardBg: unreadCardBg ?? this.unreadCardBg,
      readCardBg: readCardBg ?? this.readCardBg,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      readBorder: readBorder ?? this.readBorder,
      unreadTitle: unreadTitle ?? this.unreadTitle,
      readTitle: readTitle ?? this.readTitle,
      subtitleText: subtitleText ?? this.subtitleText,
      bodyText: bodyText ?? this.bodyText,
      unreadIconBg: unreadIconBg ?? this.unreadIconBg,
      readIconBg: readIconBg ?? this.readIconBg,
      unreadIconFg: unreadIconFg ?? this.unreadIconFg,
      readIconFg: readIconFg ?? this.readIconFg,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      errorTint: errorTint ?? this.errorTint,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarFg: snackbarFg ?? this.snackbarFg,
    );
  }

  @override
  NoticeSemanticColors lerp(
    ThemeExtension<NoticeSemanticColors>? other,
    double t,
  ) {
    if (other is! NoticeSemanticColors) return this;
    return NoticeSemanticColors(
      unreadCardBg: Color.lerp(unreadCardBg, other.unreadCardBg, t)!,
      readCardBg: Color.lerp(readCardBg, other.readCardBg, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      readBorder: Color.lerp(readBorder, other.readBorder, t)!,
      unreadTitle: Color.lerp(unreadTitle, other.unreadTitle, t)!,
      readTitle: Color.lerp(readTitle, other.readTitle, t)!,
      subtitleText: Color.lerp(subtitleText, other.subtitleText, t)!,
      bodyText: Color.lerp(bodyText, other.bodyText, t)!,
      unreadIconBg: Color.lerp(unreadIconBg, other.unreadIconBg, t)!,
      readIconBg: Color.lerp(readIconBg, other.readIconBg, t)!,
      unreadIconFg: Color.lerp(unreadIconFg, other.unreadIconFg, t)!,
      readIconFg: Color.lerp(readIconFg, other.readIconFg, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      snackbarFg: Color.lerp(snackbarFg, other.snackbarFg, t)!,
    );
  }
}

extension AppThemeBuildContextX on BuildContext {
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? const AppSpacing();

  NoticeSemanticColors get noticeColors =>
      Theme.of(this).extension<NoticeSemanticColors>()!;
}
