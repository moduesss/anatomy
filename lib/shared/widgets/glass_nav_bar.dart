import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';
import '../../app/theme/motion_tokens.dart';
import 'glass_surface.dart';

class GlassNavDestination {
  const GlassNavDestination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class GlassNavBar extends StatelessWidget {
  const GlassNavBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<GlassNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DesignTokens.screenHorizontalPadding,
        0,
        DesignTokens.screenHorizontalPadding,
        DesignTokens.space16,
      ),
      child: GlassSurface(
        blur: DesignTokens.navBarBlur,
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space8,
          vertical: DesignTokens.space8,
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(DesignTokens.radius32),
        ),
        child: Row(
          children: [
            for (var index = 0; index < destinations.length; index++)
              Expanded(
                child: _GlassNavItem(
                  destination: destinations[index],
                  isSelected: index == selectedIndex,
                  onTap: () => onSelected(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GlassNavItem extends StatefulWidget {
  const _GlassNavItem({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  final GlassNavDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_GlassNavItem> createState() => _GlassNavItemState();
}

class _GlassNavItemState extends State<_GlassNavItem> {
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
        scale: _isPressed ? 0.97 : 1,
        duration: MotionTokens.quick,
        curve: MotionTokens.standardCurve,
        child: AnimatedContainer(
          duration: MotionTokens.regular,
          curve: MotionTokens.standardCurve,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(
            vertical: DesignTokens.space12,
            horizontal: DesignTokens.space12,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? glassTheme.accentSoft
                : Colors.transparent,
            borderRadius: DesignTokens.controlRadius,
            border: widget.isSelected
                ? Border.all(color: glassTheme.strongBorder)
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.destination.icon,
                color: widget.isSelected
                    ? glassTheme.accent
                    : glassTheme.textMuted,
              ),
              const SizedBox(height: 6),
              Text(
                widget.destination.label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: widget.isSelected
                      ? glassTheme.accent
                      : glassTheme.textMuted,
                  fontWeight: widget.isSelected
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
