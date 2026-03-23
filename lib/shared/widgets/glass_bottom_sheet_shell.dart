import 'package:flutter/material.dart';

import '../../app/theme/design_tokens.dart';
import '../../app/theme/glass_theme_extension.dart';
import 'glass_surface.dart';

class GlassBottomSheetShell extends StatelessWidget {
  const GlassBottomSheetShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final glassTheme = Theme.of(context).extension<GlassThemeExtension>()!;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          DesignTokens.space16,
          DesignTokens.space16,
          DesignTokens.space16,
          DesignTokens.space16,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            // Ограничиваем высоту sheet, чтобы на небольших экранах контент
            // переходил в прокрутку, а не вызывал overflow.
            maxHeight: screenHeight * 0.82,
          ),
          child: GlassSurface(
            blur: DesignTokens.blurStrong,
            backgroundColor: glassTheme.overlayGlass,
            padding: const EdgeInsets.all(DesignTokens.space20),
            borderRadius: const BorderRadius.all(
              Radius.circular(DesignTokens.radius32),
            ),
            child: SingleChildScrollView(
              // Прокручиваем весь sheet целиком. Так даже на небольших экранах
              // и с открытой клавиатурой контент не переполняет контейнер.
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 5,
                    margin: const EdgeInsets.only(bottom: DesignTokens.space20),
                    decoration: BoxDecoration(
                      color: glassTheme.divider,
                      borderRadius: DesignTokens.pillRadius,
                    ),
                  ),
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
