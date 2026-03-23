import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';
import 'glass_surface.dart';

class GlassTextField extends StatelessWidget {
  const GlassTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.readOnly = false,
    this.onTap,
  });

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final IconData? prefixIcon;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glassTheme = theme.extension<GlassThemeExtension>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null) ...[
          Padding(
            padding: const EdgeInsets.only(
              left: DesignTokens.space4,
              bottom: DesignTokens.space8,
            ),
            child: Text(
              labelText!,
              style: theme.textTheme.labelLarge?.copyWith(
                color: glassTheme.textMuted,
              ),
            ),
          ),
        ],
        GlassSurface(
          blur: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: DesignTokens.space16,
            vertical: DesignTokens.space4,
          ),
          backgroundColor: glassTheme.overlayGlass,
          child: TextField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            style: theme.textTheme.bodyLarge,
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: prefixIcon == null
                  ? null
                  : Icon(prefixIcon, size: 20),
              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                color: glassTheme.textSoft,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              filled: false,
            ),
          ),
        ),
      ],
    );
  }
}
