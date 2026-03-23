class TaskStatus {
  const TaskStatus({
    required this.id,
    required this.name,
    required this.color,
    required this.order,
    required this.isDefault,
    required this.isCustom,
  });

  final String id;
  final String name;
  final int color;
  final int order;
  final bool isDefault;
  final bool isCustom;

  TaskStatus copyWith({
    String? id,
    String? name,
    int? color,
    int? order,
    bool? isDefault,
    bool? isCustom,
  }) {
    return TaskStatus(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      order: order ?? this.order,
      isDefault: isDefault ?? this.isDefault,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'order': order,
      'isDefault': isDefault,
      'isCustom': isCustom,
    };
  }

  factory TaskStatus.fromMap(Map<String, dynamic> map) {
    return TaskStatus(
      id: map['id'] as String,
      name: map['name'] as String,
      color: map['color'] as int,
      order: map['order'] as int? ?? 0,
      isDefault: map['isDefault'] as bool? ?? false,
      isCustom: map['isCustom'] as bool? ?? false,
    );
  }
}
