import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';
import '../../app/theme/motion_tokens.dart';

class GlassChip extends StatefulWidget {
  const GlassChip({
    super.key,
    required this.label,
    this.icon,
    this.isSelected = false,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  State<GlassChip> createState() => _GlassChipState();
}

class _GlassChipState extends State<GlassChip> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glassTheme = theme.extension<GlassThemeExtension>()!;

    final foregroundColor = widget.isSelected
        ? glassTheme.accent
        : glassTheme.textMuted;

    return GestureDetector(
      onTapDown: widget.onTap == null
          ? null
          : (_) => setState(() => _isPressed = true),
      onTapUp: widget.onTap == null
          ? null
          : (_) => setState(() => _isPressed = false),
      onTapCancel: widget.onTap == null
          ? null
          : () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? DesignTokens.pressedScaleSoft : 1,
        duration: MotionTokens.quick,
        curve: MotionTokens.standardCurve,
        child: AnimatedContainer(
          duration: MotionTokens.quick,
          curve: MotionTokens.standardCurve,
          padding: const EdgeInsets.symmetric(
            horizontal: DesignTokens.space12,
            vertical: DesignTokens.space8,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? glassTheme.accentSoft
                : glassTheme.secondaryGlass,
            borderRadius: DesignTokens.pillRadius,
            border: Border.all(
              color: widget.isSelected
                  ? glassTheme.strongBorder
                  : glassTheme.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 16, color: foregroundColor),
                const SizedBox(width: DesignTokens.space8),
              ],
              Text(
                widget.label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: foregroundColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
