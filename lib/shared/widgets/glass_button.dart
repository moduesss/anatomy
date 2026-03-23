import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';
import '../../app/theme/motion_tokens.dart';

enum GlassButtonVariant { secondary, primary }

class GlassButton extends StatefulWidget {
  const GlassButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isSelected = false,
    this.variant = GlassButtonVariant.secondary,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isSelected;
  final GlassButtonVariant variant;
  final bool expand;

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glassTheme = theme.extension<GlassThemeExtension>()!;
    final bool isPrimary = widget.variant == GlassButtonVariant.primary;
    final backgroundColor = isPrimary
        ? glassTheme.accent
        : widget.isSelected
        ? glassTheme.accentSoft
        : glassTheme.secondaryGlass;
    final borderColor = isPrimary
        ? glassTheme.accent
        : widget.isSelected
        ? glassTheme.strongBorder
        : glassTheme.border;
    final foregroundColor = isPrimary
        ? Colors.white
        : widget.isSelected
        ? glassTheme.accent
        : theme.colorScheme.onSurface;

    return GestureDetector(
      onTapDown: widget.onPressed == null
          ? null
          : (_) => setState(() => _isPressed = true),
      onTapUp: widget.onPressed == null
          ? null
          : (_) => setState(() => _isPressed = false),
      onTapCancel: widget.onPressed == null
          ? null
          : () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? DesignTokens.pressedScale : 1,
        duration: MotionTokens.quick,
        curve: MotionTokens.standardCurve,
        child: SizedBox(
          width: widget.expand ? double.infinity : null,
          child: AnimatedContainer(
            duration: MotionTokens.quick,
            curve: MotionTokens.standardCurve,
            padding: const EdgeInsets.symmetric(
              horizontal: DesignTokens.space16,
              vertical: DesignTokens.space12,
            ),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: DesignTokens.controlRadius,
              border: Border.all(color: borderColor),
            ),
            child: Row(
              mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon, size: 18, color: foregroundColor),
                  const SizedBox(width: DesignTokens.space8),
                ],
                Text(
                  widget.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: foregroundColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
