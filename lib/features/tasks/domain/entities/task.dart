
class Task {
  int id;
  String title;
  bool isCompleted;
  DateTime dueDate;
  DateTime? completedAt;

  Task({
    required this.id,
    required this.title,
    required this.isCompleted,
    required this.dueDate,
    this.completedAt,
  });
}
