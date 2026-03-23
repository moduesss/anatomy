import 'package:flutter/material.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../shared/widgets/glass_button.dart';
import '../../../../shared/widgets/glass_chip.dart';
import '../../../../shared/widgets/glass_surface.dart';
import '../../domain/models/project.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
  });

  final Project project;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  IconData get _projectIcon {
    switch (project.icon) {
      case 'school_outlined':
        return Icons.school_outlined;
      case 'flight_outlined':
        return Icons.flight_outlined;
      case 'person_outline':
        return Icons.person_outline;
      default:
        return Icons.folder_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final projectColor = Color(project.color);

    return GlassSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: projectColor.withValues(alpha: 0.16),
                  borderRadius: DesignTokens.controlRadius,
                ),
                child: Icon(_projectIcon, color: projectColor, size: 24),
              ),
              const SizedBox(width: DesignTokens.space16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(project.name, style: theme.textTheme.titleLarge),
                    const SizedBox(height: DesignTokens.space4),
                    Text(
                      project.description.isEmpty
                          ? 'No description yet'
                          : project.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.72,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: DesignTokens.space16),
          Wrap(
            spacing: DesignTokens.space12,
            runSpacing: DesignTokens.space12,
            children: [
              GlassChip(
                label: project.icon
                    .replaceAll('_outlined', '')
                    .replaceAll('_', ' '),
                icon: _projectIcon,
              ),
              GlassChip(
                label: 'Color',
                icon: Icons.palette_outlined,
                isSelected: true,
              ),
            ],
          ),
          const SizedBox(height: DesignTokens.space20),
          GlassButton(
            label: 'Open tasks',
            icon: Icons.arrow_forward_rounded,
            variant: GlassButtonVariant.primary,
            expand: true,
            onPressed: onOpen,
          ),
          const SizedBox(height: DesignTokens.space12),
          Wrap(
            spacing: DesignTokens.space12,
            runSpacing: DesignTokens.space12,
            children: [
              GlassButton(
                label: 'Edit',
                icon: Icons.edit_outlined,
                onPressed: onEdit,
              ),
              GlassButton(
                label: 'Delete',
                icon: Icons.delete_outline,
                onPressed: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
