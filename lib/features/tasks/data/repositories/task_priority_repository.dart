import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/models/task_priority.dart';

final taskPriorityRepositoryProvider = Provider<TaskPriorityRepository>((ref) {
  final localStorage = ref.watch(localStorageServiceProvider);
  return TaskPriorityRepository(localStorage.prioritiesBox);
});

class TaskPriorityRepository {
  const TaskPriorityRepository(this._box);

  final Box<Map> _box;

  List<TaskPriority> getPriorities() {
    final priorities = _box.values.map(_mapPriority).toList();
    priorities.sort((a, b) => a.level.compareTo(b.level));
    return priorities;
  }

  TaskPriority? getPriorityById(String id) {
    final rawPriority = _box.get(id);
    if (rawPriority == null) {
      return null;
    }

    return _mapPriority(rawPriority);
  }

  Future<void> savePriority(TaskPriority priority) async {
    await _box.put(priority.id, priority.toMap());
  }

  Future<void> deletePriority(String id) async {
    await _box.delete(id);
  }

  TaskPriority _mapPriority(Map rawPriority) {
    return TaskPriority.fromMap(Map<String, dynamic>.from(rawPriority));
  }
}
