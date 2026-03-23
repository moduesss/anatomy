import 'package:flutter/material.dart';

import '../../../../app/theme/design_tokens.dart';
import '../../../../shared/widgets/app_empty_state.dart';
import '../../../../shared/widgets/glass_text_field.dart';
import '../../../../shared/widgets/premium_section_header.dart';

class TemplatesScreen extends StatelessWidget {
  const TemplatesScreen({super.key});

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
            children: const [
              PremiumSectionHeader(
                overline: 'Template browser',
                title: 'Templates module',
                subtitle:
                    'This screen will host built-in and custom task templates '
                    'in stage 7. For now it demonstrates text fields, spacing '
                    'and empty-state patterns from the design system.',
              ),
              SizedBox(height: DesignTokens.space20),
              GlassTextField(
                labelText: 'Search preview',
                hintText: 'Find a template by name or category',
                prefixIcon: Icons.search_rounded,
                readOnly: true,
              ),
              SizedBox(height: DesignTokens.space20),
              AppEmptyState(
                icon: Icons.description_outlined,
                title: 'Template cards will appear here',
                description:
                    'Built-in presets and custom templates will reuse the same '
                    'glass surfaces and calm hierarchy established in stage 2.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
