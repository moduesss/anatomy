import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';
import '../../app/theme/motion_tokens.dart';
import 'glass_surface.dart';

class GlassSegmentOption<T> {
  const GlassSegmentOption({
    required this.value,
    required this.label,
    this.icon,
  });

  final T value;
  final String label;
  final IconData? icon;
}

class GlassSegmentedControl<T> extends StatelessWidget {
  const GlassSegmentedControl({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final T value;
  final List<GlassSegmentOption<T>> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      blur: DesignTokens.blurMedium,
      padding: const EdgeInsets.all(DesignTokens.space8),
      borderRadius: DesignTokens.panelRadius,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              for (final option in options)
                Expanded(
                  child: _GlassSegmentItem<T>(
                    option: option,
                    isSelected: option.value == value,
                    onTap: () => onChanged(option.value),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _GlassSegmentItem<T> extends StatefulWidget {
  const _GlassSegmentItem({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final GlassSegmentOption<T> option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_GlassSegmentItem<T>> createState() => _GlassSegmentItemState<T>();
}

class _GlassSegmentItemState<T> extends State<_GlassSegmentItem<T>> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glassTheme = theme.extension<GlassThemeExtension>()!;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? DesignTokens.pressedScale : 1,
        duration: MotionTokens.quick,
        curve: MotionTokens.standardCurve,
        child: AnimatedContainer(
          duration: MotionTokens.regular,
          curve: MotionTokens.standardCurve,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: DesignTokens.space12,
            vertical: DesignTokens.space12,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? glassTheme.accentSoft
                : Colors.transparent,
            borderRadius: DesignTokens.controlRadius,
            border: Border.all(
              color: widget.isSelected
                  ? glassTheme.strongBorder
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.option.icon != null) ...[
                Icon(
                  widget.option.icon,
                  size: 18,
                  color: widget.isSelected
                      ? glassTheme.accent
                      : glassTheme.textMuted,
                ),
                const SizedBox(width: DesignTokens.space8),
              ],
              Text(
                widget.option.label,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: widget.isSelected
                      ? glassTheme.accent
                      : glassTheme.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
