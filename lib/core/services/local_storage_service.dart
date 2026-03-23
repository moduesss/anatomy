import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_constants.dart';
import '../../features/projects/domain/models/project.dart';
import '../../features/tasks/domain/models/task.dart';
import '../../features/tasks/domain/models/task_priority.dart';
import '../../features/tasks/domain/models/task_status.dart';
import '../../features/templates/domain/models/task_template.dart';

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  throw UnimplementedError(
    'LocalStorageService must be initialized in main.dart',
  );
});

class LocalStorageService {
  bool _isInitialized = false;

  late final Box<Map> _projectsBox;
  late final Box<Map> _tasksBox;
  late final Box<Map> _statusesBox;
  late final Box<Map> _prioritiesBox;
  late final Box<Map> _templatesBox;

  Box<Map> get projectsBox => _projectsBox;
  Box<Map> get tasksBox => _tasksBox;
  Box<Map> get statusesBox => _statusesBox;
  Box<Map> get prioritiesBox => _prioritiesBox;
  Box<Map> get templatesBox => _templatesBox;

  Future<void> initialize() async {
    // Защита от повторной инициализации нужна, чтобы Hive-box не открывались
    // повторно при возможном повторном вызове сервиса.
    if (_isInitialized) {
      return;
    }

    await Hive.initFlutter();

    _projectsBox = await Hive.openBox<Map>(AppConstants.projectsBox);
    _tasksBox = await Hive.openBox<Map>(AppConstants.tasksBox);
    _statusesBox = await Hive.openBox<Map>(AppConstants.statusesBox);
    _prioritiesBox = await Hive.openBox<Map>(AppConstants.prioritiesBox);
    _templatesBox = await Hive.openBox<Map>(AppConstants.templatesBox);

    // Сначала добавляем встроенные справочники, потом demo-данные, которые на
    // них опираются.
    await _seedInitialData();
    _isInitialized = true;
  }

  Future<void> _seedInitialData() async {
    await _seedStatuses();
    await _seedPriorities();
    await _seedTemplates();
    await _seedDemoProject();
    await _seedDemoTask();
  }

  Future<void> _seedStatuses() async {
    // Если box уже заполнен, значит пользовательские или встроенные данные
    // уже существуют и перезаписывать их не нужно.
    if (_statusesBox.isNotEmpty) {
      return;
    }

    final statuses = [
      TaskStatus(
        id: AppConstants.todoStatusId,
        name: 'To Do',
        color: 0xFF7A8CA5,
        order: 0,
        isDefault: true,
        isCustom: false,
      ),
      TaskStatus(
        id: AppConstants.inProgressStatusId,
        name: 'In Progress',
        color: 0xFF3E7CB1,
        order: 1,
        isDefault: true,
        isCustom: false,
      ),
      TaskStatus(
        id: AppConstants.doneStatusId,
        name: 'Done',
        color: 0xFF3A9E7A,
        order: 2,
        isDefault: true,
        isCustom: false,
      ),
    ];

    await _statusesBox.putAll({
      for (final status in statuses) status.id: status.toMap(),
    });
  }

  Future<void> _seedPriorities() async {
    if (_prioritiesBox.isNotEmpty) {
      return;
    }

    final priorities = [
      TaskPriority(
        id: AppConstants.lowPriorityId,
        name: 'Low',
        color: 0xFF74A47F,
        level: 0,
        isDefault: true,
        isCustom: false,
      ),
      TaskPriority(
        id: AppConstants.mediumPriorityId,
        name: 'Medium',
        color: 0xFFE3A646,
        level: 1,
        isDefault: true,
        isCustom: false,
      ),
      TaskPriority(
        id: AppConstants.highPriorityId,
        name: 'High',
        color: 0xFFD86C5C,
        level: 2,
        isDefault: true,
        isCustom: false,
      ),
    ];

    await _prioritiesBox.putAll({
      for (final priority in priorities) priority.id: priority.toMap(),
    });
  }

  Future<void> _seedTemplates() async {
    if (_templatesBox.isNotEmpty) {
      return;
    }

    final templates = [
      TaskTemplate(
        id: AppConstants.devTemplateId,
        name: 'Dev',
        category: 'development',
        defaultTitle: 'Implement feature',
        defaultDescription: 'Describe the feature goal and edge cases.',
        defaultPriorityId: AppConstants.highPriorityId,
        defaultStatusId: AppConstants.todoStatusId,
        tags: const ['code', 'review'],
        isBuiltIn: true,
      ),
      TaskTemplate(
        id: AppConstants.studyTemplateId,
        name: 'Study',
        category: 'education',
        defaultTitle: 'Study session',
        defaultDescription: 'List the material and expected outcome.',
        defaultPriorityId: AppConstants.mediumPriorityId,
        defaultStatusId: AppConstants.todoStatusId,
        tags: const ['study'],
        isBuiltIn: true,
      ),
      TaskTemplate(
        id: AppConstants.travelTemplateId,
        name: 'Travel',
        category: 'travel',
        defaultTitle: 'Travel plan',
        defaultDescription: 'Add bookings, route and packing notes.',
        defaultPriorityId: AppConstants.mediumPriorityId,
        defaultStatusId: AppConstants.todoStatusId,
        tags: const ['travel', 'trip'],
        isBuiltIn: true,
      ),
      TaskTemplate(
        id: AppConstants.personalTemplateId,
        name: 'Personal',
        category: 'personal',
        defaultTitle: 'Personal task',
        defaultDescription: 'Add context, deadline and reminder if needed.',
        defaultPriorityId: AppConstants.lowPriorityId,
        defaultStatusId: AppConstants.todoStatusId,
        tags: const ['personal'],
        isBuiltIn: true,
      ),
    ];

    await _templatesBox.putAll({
      for (final template in templates) template.id: template.toMap(),
    });
  }

  Future<void> _seedDemoProject() async {
    if (_projectsBox.containsKey(AppConstants.demoProjectId)) {
      return;
    }

    final project = Project(
      id: AppConstants.demoProjectId,
      name: 'Coursework MVP',
      description: 'Initial demo project to verify local storage and routing.',
      color: 0xFF3B6D8B,
      icon: 'space_dashboard_outlined',
      createdAt: DateTime.now(),
    );

    await _projectsBox.put(project.id, project.toMap());
  }

  Future<void> _seedDemoTask() async {
    if (_tasksBox.containsKey(AppConstants.demoTaskId)) {
      return;
    }

    final now = DateTime.now();
    // Demo-задача нужна для следующего этапа, чтобы экран задач уже открывался
    // не на полностью пустом наборе данных.
    final task = Task(
      id: AppConstants.demoTaskId,
      projectId: AppConstants.demoProjectId,
      title: 'Prepare architecture outline',
      description: 'Confirm project modules and storage approach for the MVP.',
      statusId: AppConstants.inProgressStatusId,
      priorityId: AppConstants.highPriorityId,
      dueDate: now.add(const Duration(days: 3)),
      reminderDateTime: null,
      createdAt: now,
      updatedAt: now,
      templateId: AppConstants.devTemplateId,
      tags: const ['mvp', 'architecture'],
      orderIndex: 0,
    );

    await _tasksBox.put(task.id, task.toMap());
  }
}
