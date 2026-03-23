import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/models/task_status.dart';

final taskStatusRepositoryProvider = Provider<TaskStatusRepository>((ref) {
  final localStorage = ref.watch(localStorageServiceProvider);
  return TaskStatusRepository(localStorage.statusesBox);
});

class TaskStatusRepository {
  const TaskStatusRepository(this._box);

  final Box<Map> _box;

  List<TaskStatus> getStatuses() {
    final statuses = _box.values.map(_mapStatus).toList();
    statuses.sort((a, b) => a.order.compareTo(b.order));
    return statuses;
  }

  TaskStatus? getStatusById(String id) {
    final rawStatus = _box.get(id);
    if (rawStatus == null) {
      return null;
    }

    return _mapStatus(rawStatus);
  }

  Future<void> saveStatus(TaskStatus status) async {
    await _box.put(status.id, status.toMap());
  }

  Future<void> deleteStatus(String id) async {
    await _box.delete(id);
  }

  TaskStatus _mapStatus(Map rawStatus) {
    return TaskStatus.fromMap(Map<String, dynamic>.from(rawStatus));
  }
}
