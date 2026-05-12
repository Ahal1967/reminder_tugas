class Task {
  final String id;
  final String title;
  final String description;
  final DateTime deadline;
  final String priority;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority,
    this.isDone = false,
  });
}
