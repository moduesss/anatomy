import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../features/tasks/data/repositories/task_repository.dart';
import '../../data/repositories/project_repository.dart';
import '../../domain/models/project.dart';

final projectListProvider =
    StateNotifierProvider<ProjectListNotifier, List<Project>>((ref) {
      final projectRepository = ref.watch(projectRepositoryProvider);
      final taskRepository = ref.watch(taskRepositoryProvider);

      return ProjectListNotifier(
        projectRepository: projectRepository,
        taskRepository: taskRepository,
      );
    });

class ProjectListNotifier extends StateNotifier<List<Project>> {
  ProjectListNotifier({
    required ProjectRepository projectRepository,
    required TaskRepository taskRepository,
  }) : _projectRepository = projectRepository,
       _taskRepository = taskRepository,
       super([]) {
    loadProjects();
  }

  final ProjectRepository _projectRepository;
  final TaskRepository _taskRepository;

  void loadProjects() {
    state = _projectRepository.getProjects();
  }

  Future<void> createProject({
    required String name,
    required String description,
    required int color,
    required String icon,
  }) async {
    final project = Project(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      description: description.trim(),
      color: color,
      icon: icon,
      createdAt: DateTime.now(),
    );

    await _projectRepository.saveProject(project);
    loadProjects();
  }

  Future<void> updateProject({
    required Project project,
    required String name,
    required String description,
    required int color,
    required String icon,
  }) async {
    final updatedProject = project.copyWith(
      name: name.trim(),
      description: description.trim(),
      color: color,
      icon: icon,
    );

    await _projectRepository.saveProject(updatedProject);
    loadProjects();
  }

  Future<void> deleteProject(String projectId) async {
    // Удаляем и сам проект, и все связанные с ним задачи, чтобы не оставлять
    // "висячие" данные в локальном хранилище.
    await _taskRepository.deleteTasksByProjectId(projectId);
    await _projectRepository.deleteProject(projectId);
    loadProjects();
  }
}
