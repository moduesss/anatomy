import 'package:flutter/material.dart';

@immutable
class GlassThemeExtension extends ThemeExtension<GlassThemeExtension> {
  const GlassThemeExtension({
    required this.backgroundTop,
    required this.backgroundBottom,
    required this.backgroundOrb,
    required this.primaryGlass,
    required this.secondaryGlass,
    required this.overlayGlass,
    required this.border,
    required this.strongBorder,
    required this.divider,
    required this.textMuted,
    required this.textSoft,
    required this.accent,
    required this.accentSoft,
    required this.focusRing,
    required this.shadow,
  });

  final Color backgroundTop;
  final Color backgroundBottom;
  final Color backgroundOrb;
  final Color primaryGlass;
  final Color secondaryGlass;
  final Color overlayGlass;
  final Color border;
  final Color strongBorder;
  final Color divider;
  final Color textMuted;
  final Color textSoft;
  final Color accent;
  final Color accentSoft;
  final Color focusRing;
  final Color shadow;

  factory GlassThemeExtension.light() {
    return const GlassThemeExtension(
      backgroundTop: Color(0xFFF5F8FC),
      backgroundBottom: Color(0xFFE4ECF6),
      backgroundOrb: Color(0x66D8E6F5),
      primaryGlass: Color(0xCCFFFFFF),
      secondaryGlass: Color(0xA8F7FAFD),
      overlayGlass: Color(0xE6FFFFFF),
      border: Color(0x7FFFFFFF),
      strongBorder: Color(0x99FFFFFF),
      divider: Color(0x40A8B7C7),
      textMuted: Color(0xFF607085),
      textSoft: Color(0xFF7B8EA3),
      accent: Color(0xFF246B9A),
      accentSoft: Color(0x33246B9A),
      focusRing: Color(0x66246B9A),
      shadow: Color(0x16081624),
    );
  }

  factory GlassThemeExtension.dark() {
    return const GlassThemeExtension(
      backgroundTop: Color(0xFF09121C),
      backgroundBottom: Color(0xFF111F2D),
      backgroundOrb: Color(0x334D88B6),
      primaryGlass: Color(0x3DFFFFFF),
      secondaryGlass: Color(0x26FFFFFF),
      overlayGlass: Color(0x52FFFFFF),
      border: Color(0x29FFFFFF),
      strongBorder: Color(0x4DFFFFFF),
      divider: Color(0x26FFFFFF),
      textMuted: Color(0xFF9DAFC2),
      textSoft: Color(0xFF7D90A4),
      accent: Color(0xFF8FC7F0),
      accentSoft: Color(0x338FC7F0),
      focusRing: Color(0x4D8FC7F0),
      shadow: Color(0x40000000),
    );
  }

  @override
  GlassThemeExtension copyWith({
    Color? backgroundTop,
    Color? backgroundBottom,
    Color? backgroundOrb,
    Color? primaryGlass,
    Color? secondaryGlass,
    Color? overlayGlass,
    Color? border,
    Color? strongBorder,
    Color? divider,
    Color? textMuted,
    Color? textSoft,
    Color? accent,
    Color? accentSoft,
    Color? focusRing,
    Color? shadow,
  }) {
    return GlassThemeExtension(
      backgroundTop: backgroundTop ?? this.backgroundTop,
      backgroundBottom: backgroundBottom ?? this.backgroundBottom,
      backgroundOrb: backgroundOrb ?? this.backgroundOrb,
      primaryGlass: primaryGlass ?? this.primaryGlass,
      secondaryGlass: secondaryGlass ?? this.secondaryGlass,
      overlayGlass: overlayGlass ?? this.overlayGlass,
      border: border ?? this.border,
      strongBorder: strongBorder ?? this.strongBorder,
      divider: divider ?? this.divider,
      textMuted: textMuted ?? this.textMuted,
      textSoft: textSoft ?? this.textSoft,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      focusRing: focusRing ?? this.focusRing,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  GlassThemeExtension lerp(
    covariant ThemeExtension<GlassThemeExtension>? other,
    double t,
  ) {
    if (other is! GlassThemeExtension) {
      return this;
    }

    return GlassThemeExtension(
      backgroundTop: Color.lerp(backgroundTop, other.backgroundTop, t)!,
      backgroundBottom: Color.lerp(
        backgroundBottom,
        other.backgroundBottom,
        t,
      )!,
      backgroundOrb: Color.lerp(backgroundOrb, other.backgroundOrb, t)!,
      primaryGlass: Color.lerp(primaryGlass, other.primaryGlass, t)!,
      secondaryGlass: Color.lerp(secondaryGlass, other.secondaryGlass, t)!,
      overlayGlass: Color.lerp(overlayGlass, other.overlayGlass, t)!,
      border: Color.lerp(border, other.border, t)!,
      strongBorder: Color.lerp(strongBorder, other.strongBorder, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textSoft: Color.lerp(textSoft, other.textSoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}
