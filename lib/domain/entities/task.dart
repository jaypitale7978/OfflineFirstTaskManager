import 'dart:convert';

class Task {
  final int id;
  final String taskName;
  final bool isCompleted;
  final String title;

  Task({
    required this.id,
    required this.taskName,
    required this.isCompleted,
    required this.title,
  });
}
