import 'package:flutter/material.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../shared/widgets/glass_bottom_sheet_shell.dart';
import '../../../../shared/widgets/glass_button.dart';
import '../../../../shared/widgets/glass_chip.dart';
import '../../../../shared/widgets/glass_text_field.dart';
import '../../../../shared/widgets/premium_section_header.dart';
import '../../domain/models/project.dart';

class ProjectFormResult {
  const ProjectFormResult({
    required this.name,
    required this.description,
    required this.color,
    required this.icon,
  });

  final String name;
  final String description;
  final int color;
  final String icon;
}

class ProjectFormSheet extends StatefulWidget {
  const ProjectFormSheet({super.key, this.initialProject});

  final Project? initialProject;

  @override
  State<ProjectFormSheet> createState() => _ProjectFormSheetState();
}

class _ProjectFormSheetState extends State<ProjectFormSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;

  late int _selectedColor;
  late String _selectedIcon;

  static const _colorOptions = [0xFF3B6D8B, 0xFF5E8E5D, 0xFF9A6B52, 0xFF7A64A8];

  static const _iconOptions = [
    ('folder_outlined', Icons.folder_outlined, 'Workspace'),
    ('school_outlined', Icons.school_outlined, 'Study'),
    ('flight_outlined', Icons.flight_outlined, 'Travel'),
    ('person_outline', Icons.person_outline, 'Personal'),
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialProject?.name);
    _descriptionController = TextEditingController(
      text: widget.initialProject?.description,
    );
    _selectedColor = widget.initialProject?.color ?? _colorOptions.first;
    _selectedIcon = widget.initialProject?.icon ?? _iconOptions.first.$1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    // На этапе MVP достаточно простой валидации: проект без названия не создаём.
    if (_nameController.text.trim().isEmpty) {
      return;
    }

    Navigator.of(context).pop(
      ProjectFormResult(
        name: _nameController.text,
        description: _descriptionController.text,
        color: _selectedColor,
        icon: _selectedIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialProject != null;

    return GlassBottomSheetShell(
      child: SingleChildScrollView(
        // Внутренняя прокрутка нужна для маленьких экранов и открытой клавиатуры.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            PremiumSectionHeader(
              title: isEditing ? 'Edit project' : 'Create project',
              subtitle:
                  'Keep the form simple: name, short description, accent color '
                  'and one icon for quick visual recognition.',
            ),
            const SizedBox(height: DesignTokens.space20),
            GlassTextField(
              controller: _nameController,
              labelText: 'Project name',
              hintText: 'For example: Coursework MVP',
              prefixIcon: Icons.edit_outlined,
            ),
            const SizedBox(height: DesignTokens.space16),
            GlassTextField(
              controller: _descriptionController,
              labelText: 'Description',
              hintText: 'What is this project about?',
              prefixIcon: Icons.notes_outlined,
            ),
            const SizedBox(height: DesignTokens.space20),
            const Text('Color'),
            const SizedBox(height: DesignTokens.space12),
            Wrap(
              spacing: DesignTokens.space12,
              runSpacing: DesignTokens.space12,
              children: [
                for (final color in _colorOptions)
                  GestureDetector(
                    onTap: () => setState(() => _selectedColor = color),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Color(color),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _selectedColor == color
                              ? Colors.white
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: DesignTokens.space20),
            const Text('Icon'),
            const SizedBox(height: DesignTokens.space12),
            Wrap(
              spacing: DesignTokens.space12,
              runSpacing: DesignTokens.space12,
              children: [
                for (final option in _iconOptions)
                  GlassChip(
                    label: option.$3,
                    icon: option.$2,
                    isSelected: _selectedIcon == option.$1,
                    onTap: () => setState(() => _selectedIcon = option.$1),
                  ),
              ],
            ),
            const SizedBox(height: DesignTokens.space24),
            GlassButton(
              label: isEditing ? 'Save changes' : 'Create project',
              icon: isEditing ? Icons.check_rounded : Icons.add_rounded,
              variant: GlassButtonVariant.primary,
              expand: true,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
