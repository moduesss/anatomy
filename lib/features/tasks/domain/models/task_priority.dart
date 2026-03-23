class TaskPriority {
  const TaskPriority({
    required this.id,
    required this.name,
    required this.color,
    required this.level,
    required this.isDefault,
    required this.isCustom,
  });

  final String id;
  final String name;
  final int color;
  final int level;
  final bool isDefault;
  final bool isCustom;

  TaskPriority copyWith({
    String? id,
    String? name,
    int? color,
    int? level,
    bool? isDefault,
    bool? isCustom,
  }) {
    return TaskPriority(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      level: level ?? this.level,
      isDefault: isDefault ?? this.isDefault,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'level': level,
      'isDefault': isDefault,
      'isCustom': isCustom,
    };
  }

  factory TaskPriority.fromMap(Map<String, dynamic> map) {
    return TaskPriority(
      id: map['id'] as String,
      name: map['name'] as String,
      color: map['color'] as int,
      level: map['level'] as int? ?? 0,
      isDefault: map['isDefault'] as bool? ?? false,
      isCustom: map['isCustom'] as bool? ?? false,
    );
  }
}
