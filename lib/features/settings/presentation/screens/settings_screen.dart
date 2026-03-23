import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../app/theme/theme_provider.dart';
import '../../../../shared/widgets/glass_segmented_control.dart';
import '../../../../shared/widgets/glass_surface.dart';
import '../../../../shared/widgets/premium_section_header.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return SingleChildScrollView(
      padding: DesignTokens.screenPadding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: DesignTokens.contentMaxWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PremiumSectionHeader(
                overline: 'System settings',
                title: 'App theme',
                subtitle:
                    'Theme switching is already wired into the app shell and '
                    'now uses a reusable segmented control instead of a '
                    'screen-specific solution.',
              ),
              const SizedBox(height: DesignTokens.space20),
              GlassSegmentedControl<ThemeMode>(
                value: themeMode,
                options: const [
                  GlassSegmentOption(
                    value: ThemeMode.system,
                    label: 'System',
                    icon: Icons.brightness_auto_outlined,
                  ),
                  GlassSegmentOption(
                    value: ThemeMode.light,
                    label: 'Light',
                    icon: Icons.light_mode_outlined,
                  ),
                  GlassSegmentOption(
                    value: ThemeMode.dark,
                    label: 'Dark',
                    icon: Icons.dark_mode_outlined,
                  ),
                ],
                onChanged: (value) {
                  ref.read(themeModeProvider.notifier).state = value;
                },
              ),
              const SizedBox(height: DesignTokens.space20),
              const GlassSurface(
                child: PremiumSectionHeader(
                  title: 'Why this matters',
                  subtitle:
                      'Stage 2 turns the visual layer into a reusable system. '
                      'Future forms, cards, sheets and filters can now reuse '
                      'the same spacing, motion and translucency rules.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
