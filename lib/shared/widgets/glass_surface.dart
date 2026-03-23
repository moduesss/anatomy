import 'dart:ui';

import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';

class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(DesignTokens.space20),
    this.borderRadius = DesignTokens.panelRadius,
    this.blur = DesignTokens.blurSoft,
    this.backgroundColor,
    this.borderColor,
    this.alignment,
    this.shadowColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final double blur;
  final Color? backgroundColor;
  final Color? borderColor;
  final AlignmentGeometry? alignment;
  final Color? shadowColor;

  @override
  Widget build(BuildContext context) {
    final glassTheme = Theme.of(context).extension<GlassThemeExtension>()!;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? glassTheme.shadow,
            blurRadius: 28,
            spreadRadius: -12,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            alignment: alignment,
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              color: backgroundColor ?? glassTheme.primaryGlass,
              border: Border.all(color: borderColor ?? glassTheme.border),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
