import 'package:flutter/material.dart';

/// "Mushaf" palette — paper, ink, a deep verdigris green and burnished
/// gold, drawn from the colours of a hand-copied manuscript rather than a
/// screen UI kit. Surfaces are flat (no gradients, no drop shadows): depth
/// comes from hairline rules, generous space and the type itself.
///
/// The gradient/shadow fields are kept so older widgets still compile, but
/// they now resolve to flat colours and a transparent shadow.
class AppColors {
  final Color gradientStart;
  final Color gradientMiddle;
  final Color gradientEnd;
  final Color bg;
  final Color surface;
  final Color surface2;
  final Color text;
  final Color textMuted;
  final Color accent;
  final Color accentStrong;
  final Color accentSoft;
  final Color accent2;
  final Color accent2Soft;
  final Color border;
  final Color success;
  final Color successSoft;
  final Color danger;
  final Color dangerSoft;
  final Color gold;
  final Color goldSoft;
  final Color goldBorder;
  final Color heroGradientStart;
  final Color heroGradientEnd;
  final Color cardShadow;

  /// Text/icon colour that sits on [accent] (white in light mode, ink in
  /// dark mode where the accent is a pale verdigris).
  final Color onAccent;

  /// Deep panel colour for the one "ink" block a page may carry (resume
  /// card, projector slides) and the text on it.
  final Color ink;
  final Color onInk;

  /// A stronger hairline for rules that should read as structure.
  final Color rule;

  const AppColors({
    required this.gradientStart,
    required this.gradientMiddle,
    required this.gradientEnd,
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.accentStrong,
    required this.accentSoft,
    required this.accent2,
    required this.accent2Soft,
    required this.border,
    required this.success,
    required this.successSoft,
    required this.danger,
    required this.dangerSoft,
    required this.gold,
    required this.goldSoft,
    required this.goldBorder,
    required this.heroGradientStart,
    required this.heroGradientEnd,
    required this.cardShadow,
    required this.onAccent,
    required this.ink,
    required this.onInk,
    required this.rule,
  });

  static const light = AppColors(
    gradientStart: Color(0xFFF6F1E7),
    gradientMiddle: Color(0xFFF6F1E7),
    gradientEnd: Color(0xFFF6F1E7),
    bg: Color(0xFFF6F1E7),
    surface: Color(0xFFFFFCF6),
    surface2: Color(0xFFF0E9DC),
    text: Color(0xFF1D1B16),
    textMuted: Color(0xFF5F584C),
    accent: Color(0xFF1E5A48),
    accentStrong: Color(0xFF164536),
    accentSoft: Color(0xFFE1EBE3),
    accent2: Color(0xFF8E621C),
    accent2Soft: Color(0xFFF3E8D2),
    border: Color(0xFFE4DBCB),
    success: Color(0xFF2B6E4B),
    successSoft: Color(0xFFDFEDE2),
    danger: Color(0xFFA3362C),
    dangerSoft: Color(0xFFF6E1DC),
    gold: Color(0xFF94692A),
    goldSoft: Color(0xFFF3E8D2),
    goldBorder: Color(0xFFDCC59B),
    heroGradientStart: Color(0xFF173F33),
    heroGradientEnd: Color(0xFF173F33),
    cardShadow: Color(0x00000000),
    onAccent: Color(0xFFFFFCF6),
    ink: Color(0xFF173F33),
    onInk: Color(0xFFF6F1E7),
    rule: Color(0xFFD3C7B2),
  );

  static const dark = AppColors(
    gradientStart: Color(0xFF13130F),
    gradientMiddle: Color(0xFF13130F),
    gradientEnd: Color(0xFF13130F),
    bg: Color(0xFF13130F),
    surface: Color(0xFF1B1A16),
    surface2: Color(0xFF25231E),
    text: Color(0xFFEDE6D7),
    textMuted: Color(0xFFA9A191),
    accent: Color(0xFF86C4A8),
    accentStrong: Color(0xFFA3D6BE),
    accentSoft: Color(0xFF213930),
    accent2: Color(0xFFD9AE62),
    accent2Soft: Color(0xFF372E1E),
    border: Color(0xFF302E27),
    success: Color(0xFF85C9A0),
    successSoft: Color(0xFF1E3427),
    danger: Color(0xFFE8907F),
    dangerSoft: Color(0xFF442420),
    gold: Color(0xFFD6AE66),
    goldSoft: Color(0xFF372E1E),
    goldBorder: Color(0xFF6A5532),
    heroGradientStart: Color(0xFF1E3B31),
    heroGradientEnd: Color(0xFF1E3B31),
    cardShadow: Color(0x00000000),
    onAccent: Color(0xFF13130F),
    ink: Color(0xFF1E3B31),
    onInk: Color(0xFFEDE6D7),
    rule: Color(0xFF433F35),
  );
}

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final AppColors colors;
  const AppColorsExtension(this.colors);

  @override
  AppColorsExtension copyWith({AppColors? colors}) =>
      AppColorsExtension(colors ?? this.colors);

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return t < 0.5 ? this : other;
  }
}

extension BuildContextColors on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColorsExtension>()!.colors;
}
