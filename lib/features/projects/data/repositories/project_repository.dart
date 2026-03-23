import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/models/project.dart';

final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  final localStorage = ref.watch(localStorageServiceProvider);
  return ProjectRepository(localStorage.projectsBox);
});

class ProjectRepository {
  const ProjectRepository(this._box);

  final Box<Map> _box;

  List<Project> getProjects() {
    final projects = _box.values.map(_mapProject).toList();
    // Новые проекты удобнее показывать первыми, чтобы пользователь сразу видел
    // последнее изменение.
    projects.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return projects;
  }

  Project? getProjectById(String id) {
    final rawProject = _box.get(id);
    if (rawProject == null) {
      return null;
    }

    return _mapProject(rawProject);
  }

  Future<void> saveProject(Project project) async {
    await _box.put(project.id, project.toMap());
  }

  Future<void> deleteProject(String id) async {
    await _box.delete(id);
  }

  Project _mapProject(Map rawProject) {
    // Hive хранит Map без строгой типизации, поэтому перед созданием модели
    // приводим данные к привычному Map<String, dynamic>.
    return Project.fromMap(Map<String, dynamic>.from(rawProject));
  }
}
