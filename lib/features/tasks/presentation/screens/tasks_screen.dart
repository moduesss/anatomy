import 'package:flutter/material.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../shared/widgets/app_empty_state.dart';
import '../../../../shared/widgets/glass_chip.dart';
import '../../../../shared/widgets/premium_section_header.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key, required this.projectId});

  final String projectId;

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
              PremiumSectionHeader(
                overline: 'Task space',
                title: 'Tasks screen placeholder',
                subtitle:
                    'Project id: $projectId. The real task list, form and '
                    'view modes will arrive in later roadmap stages.',
              ),
              const SizedBox(height: DesignTokens.space20),
              Wrap(
                spacing: DesignTokens.space12,
                runSpacing: DesignTokens.space12,
                children: const [
                  GlassChip(label: 'Readable density'),
                  GlassChip(label: 'Custom rows'),
                  GlassChip(label: 'Motion-ready'),
                ],
              ),
              const SizedBox(height: DesignTokens.space20),
              const AppEmptyState(
                icon: Icons.checklist_rtl_outlined,
                title: 'Task views start here',
                description:
                    'This placeholder already uses the stage 2 design system, '
                    'so list, kanban and gantt views can be added later without '
                    'changing the visual language again.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
