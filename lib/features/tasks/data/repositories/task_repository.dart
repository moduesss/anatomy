import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/models/task.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final localStorage = ref.watch(localStorageServiceProvider);
  return TaskRepository(localStorage.tasksBox);
});

class TaskRepository {
  const TaskRepository(this._box);

  final Box<Map> _box;

  List<Task> getTasks() {
    final tasks = _box.values.map(_mapTask).toList();
    tasks.sort(_sortTasks);
    return tasks;
  }

  List<Task> getTasksByProjectId(String projectId) {
    final tasks = getTasks()
        .where((task) => task.projectId == projectId)
        .toList();
    tasks.sort(_sortTasks);
    return tasks;
  }

  Task? getTaskById(String id) {
    final rawTask = _box.get(id);
    if (rawTask == null) {
      return null;
    }

    return _mapTask(rawTask);
  }

  Future<void> saveTask(Task task) async {
    await _box.put(task.id, task.toMap());
  }

  Future<void> deleteTask(String id) async {
    await _box.delete(id);
  }

  Future<void> deleteTasksByProjectId(String projectId) async {
    // При удалении проекта понадобится одним действием убрать все его задачи.
    final taskIds = _box.values
        .map(_mapTask)
        .where((task) => task.projectId == projectId)
        .map((task) => task.id)
        .toList();

    await _box.deleteAll(taskIds);
  }

  Task _mapTask(Map rawTask) {
    return Task.fromMap(Map<String, dynamic>.from(rawTask));
  }

  int _sortTasks(Task left, Task right) {
    // Сначала учитываем ручной порядок внутри проекта/колонки, а если он
    // одинаковый, показываем более новые задачи выше.
    final orderComparison = left.orderIndex.compareTo(right.orderIndex);
    if (orderComparison != 0) {
      return orderComparison;
    }

    return right.createdAt.compareTo(left.createdAt);
  }
}
