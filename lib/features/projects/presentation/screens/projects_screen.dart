import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../shared/widgets/glass_button.dart';
import '../../../../shared/widgets/glass_chip.dart';
import '../../../../shared/widgets/glass_surface.dart';
import '../../../../shared/widgets/premium_section_header.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                overline: 'Stage 2 design system',
                title: 'Stage 1 project shell',
                subtitle:
                    'The shell now sits on reusable liquid-glass building '
                    'blocks instead of ad hoc placeholder visuals.',
              ),
              const SizedBox(height: DesignTokens.space20),
              Wrap(
                spacing: DesignTokens.space12,
                runSpacing: DesignTokens.space12,
                children: const [
                  GlassChip(label: 'Projects'),
                  GlassChip(label: 'Navigation ready'),
                  GlassChip(label: 'Motion tokens'),
                  GlassChip(label: 'Reusable surfaces'),
                ],
              ),
              const SizedBox(height: DesignTokens.space20),
              GlassSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const PremiumSectionHeader(
                      title: 'Demo project',
                      subtitle:
                          'Temporary card for route verification and visual '
                          'system checks before real CRUD arrives in stage 4.',
                    ),
                    const SizedBox(height: DesignTokens.space20),
                    Wrap(
                      spacing: DesignTokens.space12,
                      runSpacing: DesignTokens.space12,
                      children: const [
                        GlassChip(
                          label: 'List / Kanban / Gantt',
                          icon: Icons.view_agenda_outlined,
                        ),
                        GlassChip(
                          label: 'Soft hierarchy',
                          icon: Icons.layers_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: DesignTokens.space24),
                    GlassButton(
                      label: 'Open Task Screen Placeholder',
                      icon: Icons.arrow_forward_rounded,
                      variant: GlassButtonVariant.primary,
                      expand: true,
                      onPressed: () => context.go('/projects/demo/tasks'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
