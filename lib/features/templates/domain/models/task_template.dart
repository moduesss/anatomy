class TaskTemplate {
  const TaskTemplate({
    required this.id,
    required this.name,
    required this.category,
    required this.defaultTitle,
    required this.defaultDescription,
    required this.defaultPriorityId,
    required this.defaultStatusId,
    required this.tags,
    required this.isBuiltIn,
  });

  final String id;
  final String name;
  final String category;
  final String defaultTitle;
  final String defaultDescription;
  final String defaultPriorityId;
  final String defaultStatusId;
  final List<String> tags;
  final bool isBuiltIn;

  TaskTemplate copyWith({
    String? id,
    String? name,
    String? category,
    String? defaultTitle,
    String? defaultDescription,
    String? defaultPriorityId,
    String? defaultStatusId,
    List<String>? tags,
    bool? isBuiltIn,
  }) {
    return TaskTemplate(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      defaultTitle: defaultTitle ?? this.defaultTitle,
      defaultDescription: defaultDescription ?? this.defaultDescription,
      defaultPriorityId: defaultPriorityId ?? this.defaultPriorityId,
      defaultStatusId: defaultStatusId ?? this.defaultStatusId,
      tags: tags ?? this.tags,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'defaultTitle': defaultTitle,
      'defaultDescription': defaultDescription,
      'defaultPriorityId': defaultPriorityId,
      'defaultStatusId': defaultStatusId,
      'tags': tags,
      'isBuiltIn': isBuiltIn,
    };
  }

  factory TaskTemplate.fromMap(Map<String, dynamic> map) {
    return TaskTemplate(
      id: map['id'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      defaultTitle: map['defaultTitle'] as String? ?? '',
      defaultDescription: map['defaultDescription'] as String? ?? '',
      defaultPriorityId: map['defaultPriorityId'] as String,
      defaultStatusId: map['defaultStatusId'] as String,
      tags: List<String>.from(map['tags'] as List? ?? const []),
      isBuiltIn: map['isBuiltIn'] as bool? ?? false,
    );
  }
}
