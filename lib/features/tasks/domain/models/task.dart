class Task {
  const Task({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.statusId,
    required this.priorityId,
    required this.dueDate,
    required this.reminderDateTime,
    required this.createdAt,
    required this.updatedAt,
    required this.templateId,
    required this.tags,
    required this.orderIndex,
  });

  final String id;
  final String projectId;
  final String title;
  final String description;
  final String statusId;
  final String priorityId;
  final DateTime? dueDate;
  final DateTime? reminderDateTime;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? templateId;
  final List<String> tags;
  final int orderIndex;

  Task copyWith({
    String? id,
    String? projectId,
    String? title,
    String? description,
    String? statusId,
    String? priorityId,
    DateTime? dueDate,
    DateTime? reminderDateTime,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? templateId,
    List<String>? tags,
    int? orderIndex,
  }) {
    return Task(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      description: description ?? this.description,
      statusId: statusId ?? this.statusId,
      priorityId: priorityId ?? this.priorityId,
      dueDate: dueDate ?? this.dueDate,
      reminderDateTime: reminderDateTime ?? this.reminderDateTime,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      templateId: templateId ?? this.templateId,
      tags: tags ?? this.tags,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'projectId': projectId,
      'title': title,
      'description': description,
      'statusId': statusId,
      'priorityId': priorityId,
      'dueDate': dueDate?.toIso8601String(),
      'reminderDateTime': reminderDateTime?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'templateId': templateId,
      'tags': tags,
      'orderIndex': orderIndex,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      projectId: map['projectId'] as String,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      statusId: map['statusId'] as String,
      priorityId: map['priorityId'] as String,
      dueDate: map['dueDate'] == null
          ? null
          : DateTime.parse(map['dueDate'] as String),
      reminderDateTime: map['reminderDateTime'] == null
          ? null
          : DateTime.parse(map['reminderDateTime'] as String),
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      templateId: map['templateId'] as String?,
      tags: List<String>.from(map['tags'] as List? ?? const []),
      orderIndex: map['orderIndex'] as int? ?? 0,
    );
  }
}
