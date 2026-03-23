import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/projects/presentation/screens/projects_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/tasks/presentation/screens/tasks_screen.dart';
import '../features/templates/presentation/screens/templates_screen.dart';
import '../shared/widgets/glass_nav_bar.dart';
import '../shared/widgets/glass_surface.dart';
import 'theme/app_transitions.dart';
import 'theme/design_tokens.dart';
import 'theme/glass_theme_extension.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.projects.path,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(currentLocation: state.uri.path, child: child);
        },
        routes: [
          GoRoute(
            path: AppRoute.projects.path,
            name: AppRoute.projects.name,
            pageBuilder: (context, state) => AppTransitions.buildPage(
              state: state,
              child: const ProjectsScreen(),
            ),
            routes: [
              GoRoute(
                path: ':projectId/tasks',
                name: AppRoute.tasks.name,
                pageBuilder: (context, state) => AppTransitions.buildPage(
                  state: state,
                  child: TasksScreen(
                    projectId: state.pathParameters['projectId'] ?? '',
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoute.templates.path,
            name: AppRoute.templates.name,
            pageBuilder: (context, state) => AppTransitions.buildPage(
              state: state,
              child: const TemplatesScreen(),
            ),
          ),
          GoRoute(
            path: AppRoute.settings.path,
            name: AppRoute.settings.name,
            pageBuilder: (context, state) => AppTransitions.buildPage(
              state: state,
              child: const SettingsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
});

enum AppRoute {
  projects(name: 'projects', path: '/projects'),
  tasks(name: 'tasks', path: '/projects/:projectId/tasks'),
  templates(name: 'templates', path: '/templates'),
  settings(name: 'settings', path: '/settings');

  const AppRoute({required this.name, required this.path});

  final String name;
  final String path;
}

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.currentLocation,
    required this.child,
  });

  final String currentLocation;
  final Widget child;

  static const _destinations = <({String label, IconData icon, String path})>[
    (label: 'Projects', icon: Icons.folder_outlined, path: '/projects'),
    (label: 'Templates', icon: Icons.description_outlined, path: '/templates'),
    (label: 'Settings', icon: Icons.settings_outlined, path: '/settings'),
  ];

  int _selectedIndex() {
    if (currentLocation.startsWith('/templates')) {
      return 1;
    }

    if (currentLocation.startsWith('/settings')) {
      return 2;
    }

    return 0;
  }

  String _title() {
    if (currentLocation.startsWith('/projects/') &&
        currentLocation.endsWith('/tasks')) {
      return 'Project Tasks';
    }

    return _destinations[_selectedIndex()].label;
  }

  @override
  Widget build(BuildContext context) {
    final glassTheme = Theme.of(context).extension<GlassThemeExtension>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [glassTheme.backgroundTop, glassTheme.backgroundBottom],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -120,
              right: -60,
              child: IgnorePointer(
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: glassTheme.backgroundOrb,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      DesignTokens.screenHorizontalPadding,
                      DesignTokens.space16,
                      DesignTokens.screenHorizontalPadding,
                      DesignTokens.space16,
                    ),
                    child: GlassSurface(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DesignTokens.space20,
                        vertical: DesignTokens.space16,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_title(), style: textTheme.headlineSmall),
                                const SizedBox(height: DesignTokens.space4),
                                Text(
                                  'Quiet planning space with premium shell foundations.',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: glassTheme.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: glassTheme.accentSoft,
                              borderRadius: DesignTokens.controlRadius,
                              border: Border.all(color: glassTheme.border),
                            ),
                            child: Icon(
                              Icons.auto_awesome_outlined,
                              color: glassTheme.accent,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(child: child),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: GlassNavBar(
        selectedIndex: _selectedIndex(),
        destinations: const [
          GlassNavDestination(label: 'Projects', icon: Icons.folder_outlined),
          GlassNavDestination(
            label: 'Templates',
            icon: Icons.description_outlined,
          ),
          GlassNavDestination(label: 'Settings', icon: Icons.settings_outlined),
        ],
        onSelected: (index) {
          context.go(_destinations[index].path);
        },
      ),
    );
  }
}
