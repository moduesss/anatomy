import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:anatomy/app/theme/app_theme.dart';
import 'package:anatomy/features/projects/domain/models/project.dart';
import 'package:anatomy/features/projects/presentation/widgets/project_card.dart';

void main() {
  testWidgets('project card renders stage 4 project actions', (
    WidgetTester tester,
  ) async {
    final project = Project(
      id: 'project-test',
      name: 'Coursework MVP',
      description: 'Local test project for the stage 4 projects screen.',
      color: 0xFF3B6D8B,
      icon: 'folder_outlined',
      createdAt: DateTime(2026, 3, 23),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: ProjectCard(
            project: project,
            onOpen: () {},
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Coursework MVP'), findsOneWidget);
    expect(find.text('Open tasks'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
  });
}
