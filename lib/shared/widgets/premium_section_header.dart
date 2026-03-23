import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';

class PremiumSectionHeader extends StatelessWidget {
  const PremiumSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.overline,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;
  final String? overline;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glassTheme = theme.extension<GlassThemeExtension>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (overline != null) ...[
                Text(
                  overline!,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: glassTheme.accent,
                  ),
                ),
                const SizedBox(height: DesignTokens.space8),
              ],
              Text(title, style: theme.textTheme.headlineMedium),
              const SizedBox(height: DesignTokens.space8),
              Text(
                subtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: glassTheme.textMuted,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: DesignTokens.space16),
          trailing!,
        ],
      ],
    );
  }
}
