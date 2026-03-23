class AISuggestion {
  const AISuggestion({
    required this.title,
    required this.description,
    required this.suggestedPriority,
    required this.suggestedTemplate,
    required this.subtasks,
  });

  final String title;
  final String description;
  final String suggestedPriority;
  final String suggestedTemplate;
  final List<String> subtasks;
}
