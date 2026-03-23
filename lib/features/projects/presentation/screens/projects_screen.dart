import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../shared/widgets/app_empty_state.dart';
import '../../../../shared/widgets/glass_bottom_sheet_shell.dart';
import '../../../../shared/widgets/glass_button.dart';
import '../../../../shared/widgets/premium_section_header.dart';
import '../../domain/models/project.dart';
import '../providers/project_provider.dart';
import '../widgets/project_card.dart';
import '../widgets/project_form_sheet.dart';

class ProjectsScreen extends ConsumerWidget {
  const ProjectsScreen({super.key});

  Future<void> _openProjectForm(
    BuildContext context,
    WidgetRef ref, {
    Project? project,
  }) async {
    // Форму открываем как bottom sheet, чтобы создание и редактирование не
    // уводили пользователя на отдельный временный экран.
    final result = await showModalBottomSheet<ProjectFormResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: ProjectFormSheet(initialProject: project),
        );
      },
    );

    if (result == null) {
      return;
    }

    final notifier = ref.read(projectListProvider.notifier);
    if (project == null) {
      await notifier.createProject(
        name: result.name,
        description: result.description,
        color: result.color,
        icon: result.icon,
      );
      return;
    }

    await notifier.updateProject(
      project: project,
      name: result.name,
      description: result.description,
      color: result.color,
      icon: result.icon,
    );
  }

  Future<void> _confirmDeleteProject(
    BuildContext context,
    WidgetRef ref,
    Project project,
  ) async {
    final shouldDelete = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GlassBottomSheetShell(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const PremiumSectionHeader(
                title: 'Delete project?',
                subtitle:
                    'This action removes the project and all its saved tasks from local storage.',
              ),
              const SizedBox(height: DesignTokens.space12),
              Text(project.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: DesignTokens.space24),
              Row(
                children: [
                  Expanded(
                    child: GlassButton(
                      label: 'Cancel',
                      icon: Icons.close_rounded,
                      expand: true,
                      onPressed: () => Navigator.of(context).pop(false),
                    ),
                  ),
                  const SizedBox(width: DesignTokens.space12),
                  Expanded(
                    child: GlassButton(
                      label: 'Delete',
                      icon: Icons.delete_outline,
                      variant: GlassButtonVariant.primary,
                      expand: true,
                      onPressed: () => Navigator.of(context).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );

    if (shouldDelete != true) {
      return;
    }

    await ref.read(projectListProvider.notifier).deleteProject(project.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = ref.watch(projectListProvider);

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
                overline: 'Projects',
                title: 'Project workspace',
                subtitle: projects.isEmpty
                    ? 'Create the first project to start building tasks, '
                          'views and templates around real data.'
                    : 'Projects are now stored locally and can be created, '
                          'edited, removed and opened.',
                trailing: GlassButton(
                  label: 'New project',
                  icon: Icons.add_rounded,
                  variant: GlassButtonVariant.primary,
                  onPressed: () => _openProjectForm(context, ref),
                ),
              ),
              const SizedBox(height: DesignTokens.space20),
              if (projects.isEmpty)
                AppEmptyState(
                  icon: Icons.folder_copy_outlined,
                  title: 'No projects yet',
                  description:
                      'The screen is ready for real CRUD. Create the first project '
                      'and it will be saved to local storage with Hive.',
                  actionLabel: 'Create project',
                  onAction: () => _openProjectForm(context, ref),
                )
              else
                Column(
                  children: [
                    for (final project in projects) ...[
                      ProjectCard(
                        project: project,
                        onOpen: () =>
                            context.go('/projects/${project.id}/tasks'),
                        onEdit: () =>
                            _openProjectForm(context, ref, project: project),
                        onDelete: () =>
                            _confirmDeleteProject(context, ref, project),
                      ),
                      const SizedBox(height: DesignTokens.space16),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
