import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/models/task_template.dart';

final templateRepositoryProvider = Provider<TemplateRepository>((ref) {
  final localStorage = ref.watch(localStorageServiceProvider);
  return TemplateRepository(localStorage.templatesBox);
});

class TemplateRepository {
  const TemplateRepository(this._box);

  final Box<Map> _box;

  List<TaskTemplate> getTemplates() {
    final templates = _box.values.map(_mapTemplate).toList();
    templates.sort((a, b) {
      if (a.isBuiltIn != b.isBuiltIn) {
        return a.isBuiltIn ? -1 : 1;
      }

      return a.name.compareTo(b.name);
    });
    return templates;
  }

  TaskTemplate? getTemplateById(String id) {
    final rawTemplate = _box.get(id);
    if (rawTemplate == null) {
      return null;
    }

    return _mapTemplate(rawTemplate);
  }

  Future<void> saveTemplate(TaskTemplate template) async {
    await _box.put(template.id, template.toMap());
  }

  Future<void> deleteTemplate(String id) async {
    await _box.delete(id);
  }

  TaskTemplate _mapTemplate(Map rawTemplate) {
    return TaskTemplate.fromMap(Map<String, dynamic>.from(rawTemplate));
  }
}
